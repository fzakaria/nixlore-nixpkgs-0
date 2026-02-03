From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpprobe: 0.8.0 -> 0.10.12
Date: Tue, 03 Feb 2026 23:38:33 +0000
Message-ID: <485590.rc2761510296@nixpkgs.nixlore.dev>
In-Reply-To: <485590.patch.3406be4938f1@nixpkgs.nixlore.dev>
References: <485590@nixpkgs.nixlore.dev> <485590.patch.3406be4938f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485590#discussion_r2761510296
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpprobe/package.nix b/pkgs/by-name/wp/wpprobe/package.nix
> @@ -8,16 +8,16 @@
> [...]
>      repo = "wpprobe";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-Cu0Bs9oDD/OAKASLXsLPve0e92PoHUaLmk6C+VDIaCU=";
> +    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
>    };
>  
> -  vendorHash = "sha256-pAKFrdja+rH0kiJH6hToZwLjE8lLBHFAUCjnCLbgxVo=";
> +  vendorHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";

This should be reverted.
