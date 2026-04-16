From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] migrate-to-uv: 0.11.1 -> 0.12.0
Date: Thu, 16 Apr 2026 22:45:13 +0000
Message-ID: <510496.rc3096811494@nixpkgs.nixlore.dev>
In-Reply-To: <510496.patch.4d5beb48978f@nixpkgs.nixlore.dev>
References: <510496@nixpkgs.nixlore.dev> <510496.patch.4d5beb48978f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510496#discussion_r3096811494
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/migrate-to-uv/package.nix b/pkgs/by-name/mi/migrate-to-uv/package.nix
> @@ -39,8 +39,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>  
>    meta = {
>      description = "Migrate a project from Poetry/Pipenv/pip-tools/pip to uv package manager";
> -    homepage = "https://mkniewallner.github.io/migrate-to-uv/";
> -    changelog = "https://github.com/mkniewallner/migrate-to-uv/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    homepage = "https://osprey-oss.github.io/migrate-to-uv/";
> +    changelog = "${finalAttrs.meta.homepage}CHANGELOG/";

I cannot click on that url, please revert to the literal url
