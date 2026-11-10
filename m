From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] galene-stt: init at 0.4; nixos/galene-stt: init
Date: Tue, 10 Nov 2026 16:18:57 +0000
Message-ID: <583596.rc4527436274@nixpkgs.nixlore.dev>
In-Reply-To: <583596.rc4526610152@nixpkgs.nixlore.dev>
References: <583596@nixpkgs.nixlore.dev> <583596.rc4526610152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583596#discussion_r4527436274
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/galene.nix b/nixos/tests/galene.nix
> @@ -1,92 +1,127 @@
> -{ runTest }:
> +{ runTest, pkgsLinux }:

Oof, `pkgs` passed to the module is literally `pkgsLinux`.

https://github.com/NixOS/nixpkgs/blob/673fa2836cf773d1f3f47d14ac1bba6f2cffa04b/nixos/tests/read-only-pkgs.nix#L16
