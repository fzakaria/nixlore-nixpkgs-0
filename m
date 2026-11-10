From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] galene-stt: init at 0.4; nixos/galene-stt: init
Date: Tue, 10 Nov 2026 15:33:59 +0000
Message-ID: <583596.rc4526877242@nixpkgs.nixlore.dev>
In-Reply-To: <583596.rc4526610152@nixpkgs.nixlore.dev>
References: <583596@nixpkgs.nixlore.dev> <583596.rc4526610152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583596#discussion_r4526877242
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/galene.nix b/nixos/tests/galene.nix
> @@ -1,92 +1,127 @@
> -{ runTest }:
> +{ runTest, pkgsLinux }:

> We need to use either pkgs, or pkgsLinux to have the Firefox override shared for all 4 tests.

The question is why use `pkgsLinux` over `pkgs`? If the motivation is an issue, we should say so.
