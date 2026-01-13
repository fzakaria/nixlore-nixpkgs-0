From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencore: init at 1.0.6
Date: Tue, 13 Jan 2026 08:28:01 +0000
Message-ID: <479419.rc2685376522@nixpkgs.nixlore.dev>
In-Reply-To: <479419.patch.f1f5d86123ee@nixpkgs.nixlore.dev>
References: <479419@nixpkgs.nixlore.dev> <479419.patch.f1f5d86123ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479419#discussion_r2685376522
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencore/package.nix b/pkgs/by-name/op/opencore/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Modular UEFI bootloader for multiple operating systems";
> +    homepage = "https://github.com/acidanthera/OpenCorePkg";
> +    license = lib.licenses.bsd3;

Probably best to make a comment about the legalities of opencore.
