From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] migrate-to-uv: 0.11.1 -> 0.12.0
Date: Thu, 16 Apr 2026 22:44:49 +0000
Message-ID: <510496.rc3096808928@nixpkgs.nixlore.dev>
In-Reply-To: <510496.patch.4d5beb48978f@nixpkgs.nixlore.dev>
References: <510496@nixpkgs.nixlore.dev> <510496.patch.4d5beb48978f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510496#discussion_r3096808928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/migrate-to-uv/package.nix b/pkgs/by-name/mi/migrate-to-uv/package.nix
> @@ -11,19 +11,19 @@
>  
>  python3.pkgs.buildPythonApplication (finalAttrs: {
>    pname = "migrate-to-uv";
> -  version = "0.11.1";
> +  version = "0.12.0";

The commit title should contain the version update.
