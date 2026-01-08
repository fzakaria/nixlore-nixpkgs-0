From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ws-butler: avoid `fetchFromSavannah`
Date: Thu, 08 Jan 2026 07:54:50 +0000
Message-ID: <477666.rc2671292662@nixpkgs.nixlore.dev>
In-Reply-To: <477666.r3638218758@nixpkgs.nixlore.dev>
References: <477666@nixpkgs.nixlore.dev> <477666.r3638218758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477666#discussion_r2671292662
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -651,8 +651,6 @@ with pkgs;
>  
>    fetchFromBitbucket = callPackage ../build-support/fetchbitbucket { };
>  
> -  fetchFromSavannah = callPackage ../build-support/fetchsavannah { };

Should add an alias, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#steps-to-remove-a-package-from-nixpkgs
