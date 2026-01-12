From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: init at 1.1.41
Date: Mon, 12 Jan 2026 17:52:10 +0000
Message-ID: <479132.rc2683293851@nixpkgs.nixlore.dev>
In-Reply-To: <479132.r3651952994@nixpkgs.nixlore.dev>
References: <479132@nixpkgs.nixlore.dev> <479132.r3651952994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479132#discussion_r2683293851
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -4,27 +4,28 @@
> [...]
>    writableTmpDirAsHomeHook,
> +  versionCheckHook,
>  }:
> -let
> +stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "opencode";
> -  version = "1.1.11";
> +  version = "1.1.13";

Please make a separate PR for the version bump.
