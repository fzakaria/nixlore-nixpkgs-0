From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] see-cat: 0.9.0 -> 0.9.1
Date: Sun, 15 Mar 2026 15:15:48 +0000
Message-ID: <500092.rc2936881383@nixpkgs.nixlore.dev>
In-Reply-To: <500092.rc2936880064@nixpkgs.nixlore.dev>
References: <500092@nixpkgs.nixlore.dev> <500092.rc2936880064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500092#discussion_r2936881383
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/see-cat/package.nix b/pkgs/by-name/se/see-cat/package.nix
> @@ -5,16 +5,16 @@
> [...]
>    pname = "see-cat";
> -  version = "0.9.0";
> +  version = "0.9.1";
>  
>    src = fetchFromGitHub {
>      owner = "guilhermeprokisch";
>      repo = "see";
>      rev = "v${finalAttrs.version}";

We can use this opportunity to change this too, if you don’t mind.
