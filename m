From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentxl: use generated code as src instead of repo
Date: Thu, 26 Mar 2026 15:26:38 +0000
Message-ID: <501157.rc2995811393@nixpkgs.nixlore.dev>
In-Reply-To: <501157.patch.49a9dd1c349c@nixpkgs.nixlore.dev>
References: <501157@nixpkgs.nixlore.dev> <501157.patch.49a9dd1c349c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501157#discussion_r2995811393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentxl/package.nix b/pkgs/by-name/op/opentxl/package.nix
> @@ -2,44 +2,38 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "CordyJ";
> -    repo = "OpenTxl";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-Gh0OEZ5pGhbxDIKYuBLdzUV7Ezn+7elm146ccpJ5bn8=";
> +  # The code generation part of the upstream build system relies on an x86-only binary,
> +  # so the generated code is fetched from the GitHub release instead

It is not a common binary which we can just provide ourselves?
