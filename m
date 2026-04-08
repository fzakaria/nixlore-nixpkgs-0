From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peco: 0.5.11 -> 0.6.0
Date: Wed, 08 Apr 2026 14:41:38 +0000
Message-ID: <507914.rc3052111974@nixpkgs.nixlore.dev>
In-Reply-To: <507914.rc3052105344@nixpkgs.nixlore.dev>
References: <507914@nixpkgs.nixlore.dev> <507914.rc3052105344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507914#discussion_r3052111974
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peco/package.nix b/pkgs/by-name/pe/peco/package.nix
> @@ -2,22 +2,29 @@
> [...]
> +  version = "0.6.0";
>  
>    subPackages = [ "cmd/peco" ];
>  
>    src = fetchFromGitHub {
>      owner = "peco";
>      repo = "peco";
>      rev = "v${finalAttrs.version}";

This is non-blocking, but since you've already touched the file, I thought we might change these as well to follow more "modern" standards.
