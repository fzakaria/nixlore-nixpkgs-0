From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pelican-wings: 1.0.0-rc.1 -> 1.0.0-rc.2
Date: Thu, 12 Nov 2026 09:41:21 +0000
Message-ID: <587087.rc4548718808@nixpkgs.nixlore.dev>
In-Reply-To: <587087.patch.fba166e8c70e@nixpkgs.nixlore.dev>
References: <587087@nixpkgs.nixlore.dev> <587087.patch.fba166e8c70e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587087#discussion_r4548718808
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/pelican-wings/package.nix b/pkgs/by-name/pe/pelican-wings/package.nix
> @@ -48,6 +48,8 @@ buildGoModule (finalAttrs: {
>      };
>    };
>  
> +  checkFlags = [ "-skip=^TestFilesystem_" ];

Can you add a comment as to why this is skipped? I assume it fails, but why?
