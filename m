From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: add shebang fixup hook
Date: Wed, 22 Oct 2025 22:40:37 +0000
Message-ID: <449340.c3434431220@nixpkgs.nixlore.dev>
In-Reply-To: <449340@nixpkgs.nixlore.dev>
References: <449340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449340#issuecomment-3434431220
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what if you add python to buildInputs in addition to the existing python in nativeBuildInputs?

I still get the disallowed references error.

> where is this logic? I have never heard of it

https://github.com/NixOS/nixpkgs/blob/bc2d5988780f02c26daea44016df56a1dc4fb8e2/pkgs/development/interpreters/python/mk-python-derivation.nix#L282

It's been around for a few years by now.
