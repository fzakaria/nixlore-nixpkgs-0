From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devShell interface
Date: Sun, 26 Apr 2026 00:01:01 +0000
Message-ID: <509697.c4320846707@nixpkgs.nixlore.dev>
In-Reply-To: <509697@nixpkgs.nixlore.dev>
References: <509697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509697#issuecomment-4320846707
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix run .#hello.devShell` works now! And it is trivial for the bootstrap derivations in the future to override the shell used by `stdenvDevShell`. The only remaining issue with implementing devshells for bootstrap derivations is the lack of `overrideAttrs` support. I will maybe work on that in a follow-up.
