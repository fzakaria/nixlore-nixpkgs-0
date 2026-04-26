From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lpac, easylpac: fix Darwin build
Date: Sun, 26 Apr 2026 17:31:52 +0000
Message-ID: <513669.rc3143865179@nixpkgs.nixlore.dev>
In-Reply-To: <513669.patch.560218b4271d@nixpkgs.nixlore.dev>
References: <513669@nixpkgs.nixlore.dev> <513669.patch.560218b4271d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513669#discussion_r3143865179
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easylpac/package.nix b/pkgs/by-name/ea/easylpac/package.nix
> @@ -31,6 +31,13 @@ buildGoModule rec {
>  
>    vendorHash = "sha256-52I8hlnoHPhygwr0dxDP50X2A7Gsh0v/0SGQFH3FG/8=";
>  
> +  # also include $PATH lookup logic for `lpac` in the darwin case.

We can drop this and bump to 0.8.0.3 instead, this change has been merged.
