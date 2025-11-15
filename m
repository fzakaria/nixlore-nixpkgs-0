From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages: python wrapper doesn't load generated env on x86_64-linux (emulated on darwin with rosetta)
Date: Sat, 15 Nov 2025 16:53:31 +0000
Message-ID: <461884.c3536669488@nixpkgs.nixlore.dev>
In-Reply-To: <461884@nixpkgs.nixlore.dev>
References: <461884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461884#issuecomment-3536669488
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the source in nixpkgs, this line

https://github.com/NixOS/nixpkgs/blob/dc55488e60c02e9125ea9f42e32235ff55b2f435/pkgs/build-support/writers/scripts.nix#L1202

looks suspicious to me. Wouldn't that always be true? To me this reads like if something is not this or not that. Likely not the reason for this bug, but strange none the less.

Introduced here: https://github.com/NixOS/nixpkgs/commit/f6e0ee5545889996bf926bd6c726084b72aca22e - sadly the commit comment doesn't make clear to my why this change was done.
