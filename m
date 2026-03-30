From: "savedra1" <savedra1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipse: 1.1.0 -> 1.2.1
Date: Mon, 30 Mar 2026 18:51:41 +0000
Message-ID: <484504.rc3011597692@nixpkgs.nixlore.dev>
In-Reply-To: <484504.rc3006739929@nixpkgs.nixlore.dev>
References: <484504@nixpkgs.nixlore.dev> <484504.rc3006739929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484504#discussion_r3011597692
X-GitHub-Login: savedra1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clipse/package.nix b/pkgs/by-name/cl/clipse/package.nix
> @@ -2,20 +2,41 @@
> [...]
> +  version = "1.2.1";
>  
>    src = fetchFromGitHub {
>      owner = "savedra1";
>      repo = "clipse";
> -    rev = "v${finalAttrs.version}";
> -    hash = "sha256-yUkHT7SZT7Eudvk1n43V+WGWqUKtXaV+p4ySMK/XzQw=";
> +    tag = "v1.2.1";

@drupol I have updated.
