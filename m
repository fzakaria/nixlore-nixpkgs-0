From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miracle-wm: 0.6.2-unstable-2025-08-27 -> 0.7.0
Date: Thu, 04 Sep 2025 08:16:02 +0000
Message-ID: <440086.rc2321234490@nixpkgs.nixlore.dev>
In-Reply-To: <440086.patch.859f9f021183@nixpkgs.nixlore.dev>
References: <440086@nixpkgs.nixlore.dev> <440086.patch.859f9f021183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440086#discussion_r2321234490
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miracle-wm/package.nix b/pkgs/by-name/mi/miracle-wm/package.nix
> @@ -31,13 +31,13 @@
> [...]
> +  version = "0.7.0";
>  
>    src = fetchFromGitHub {
>      owner = "miracle-wm-org";
>      repo = "miracle-wm";
> -    rev = "0a55a023adf511b042f922aeba666744805be988";
> -    hash = "sha256-yf7knY1tNFeCwePsfTAMAxIma+ZeZUvqpMJe7ABahEw=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
