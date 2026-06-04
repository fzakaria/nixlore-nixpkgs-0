From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] factor: deploy script reports its path (fixes 0.101 compat) + setting 0.101 as the default
Date: Thu, 04 Jun 2026 12:20:27 +0000
Message-ID: <527945.rc3355913846@nixpkgs.nixlore.dev>
In-Reply-To: <527945.patch.401cab2cb7ff@nixpkgs.nixlore.dev>
References: <527945@nixpkgs.nixlore.dev> <527945.patch.401cab2cb7ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527945#discussion_r3355913846
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5934,7 +5934,7 @@ with pkgs;
>        stdenv = clangStdenv;
>      };
>    };
> -  factorPackages = factorPackages-0_100;
> +  factorPackages = factorPackages-0_101;

This was the original goal 😅
