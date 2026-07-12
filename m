From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/discourse: discourse-assets-2026.1.4 build fails with "mini_racer_extension.so: undefined symbol: _ZN6icu_788ByteSink15GetAppendBufferEiiPciPi"
Date: Sun, 12 Jul 2026 20:10:28 +0000
Message-ID: <538128.c4952599195@nixpkgs.nixlore.dev>
In-Reply-To: <538128@nixpkgs.nixlore.dev>
References: <538128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538128#issuecomment-4952599195
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a PR with a fix, please have a look.

>Building the discourse package itself goes fine (nix build nixpkgs#discourse).

You're probably building a version that doesn't include the commit mentioned above. `nix build github:nixos/nixpkgs/nixos-26.05#discourse.assets` does fail.
