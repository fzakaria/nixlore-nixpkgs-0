From: "BachErik" <BachErik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-toolbox: fix desktop entry, so other programs can open jetbrains-toolbox
Date: Thu, 22 Jan 2026 15:36:51 +0000
Message-ID: <453271.c3785059754@nixpkgs.nixlore.dev>
In-Reply-To: <453271@nixpkgs.nixlore.dev>
References: <453271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453271#issuecomment-3785059754
X-GitHub-Login: BachErik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't understand it at that time, but now I do:
The `buildFHSEnv` only takes certain arguments as the wiki states/lists: https://nixos.org/manual/nixpkgs/unstable/#sec-fhs-environments
`nativeBuildInputs`, which is needed for `copyDesktopItems`, is not one of those arguments.
That's why you can use `copyDesktopItems` in a `buildFHSEnv`.
I am sorry for the confusion.
