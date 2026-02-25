From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: 0.27.1 -> 0.28.0
Date: Wed, 25 Feb 2026 22:45:17 +0000
Message-ID: <492298.rc2855882644@nixpkgs.nixlore.dev>
In-Reply-To: <492298@nixpkgs.nixlore.dev>
References: <492298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492298#discussion_r2855882644
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/premake/5.nix b/pkgs/development/tools/misc/premake/5.nix
> @@ -13,13 +13,13 @@
> [...]
>    pname = "premake5";
> -  version = "5.0.0-beta4";
> +  version = "5.0.0-beta8";
>  
>    src = fetchFromGitHub {
>      owner = "premake";
>      repo = "premake-core";
>      rev = "v${finalAttrs.version}";

rev -> tag
