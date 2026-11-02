From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `android-studio`: doesn't work with `jetbrains.plugins.addPlugins`
Date: Mon, 02 Nov 2026 09:31:48 +0000
Message-ID: <479647.c6573723465@nixpkgs.nixlore.dev>
In-Reply-To: <479647@nixpkgs.nixlore.dev>
References: <479647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479647#issuecomment-6573723465
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping this since it's been a while.

I followed the links shared by @theCapypara. And then I checked whether Android Studio is built using `mkJetBrainsProduct`. Turns out it's not. [[Source File](https://github.com/NixOS/nixpkgs/blob/3507d4312b4da22fcdd8485058bdcd83807f19d3/pkgs/applications/editors/android-studio/common.nix)]

So the options seem to be:

- Using `mkJetBrainsProduct` to build Android Studio.
- Adding a way to use plugins to the existing Android Studio derivation without `mkJetBrainsProduct`.

@numinit @JohnRTitor, do either of you have a preference between those?
I'm happy to try a PR if I know which direction would be accepted.
