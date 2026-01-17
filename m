From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sssd: remove unnecessary capabilities
Date: Sat, 17 Jan 2026 15:09:22 +0000
Message-ID: <479292.rc2701211584@nixpkgs.nixlore.dev>
In-Reply-To: <479292.patch.bcadb5d44f23@nixpkgs.nixlore.dev>
References: <479292@nixpkgs.nixlore.dev> <479292.patch.bcadb5d44f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479292#discussion_r2701211584
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sssd.nix b/nixos/modules/services/misc/sssd.nix
> @@ -157,20 +157,7 @@ in
> [...]
> -            "CAP_FOWNER"
> -            "CAP_SETGID"
> -            "CAP_SETUID"
> -            "CAP_SYS_ADMIN"
> -            "CAP_SYS_RESOURCE"
> -            "CAP_BLOCK_SUSPEND"
> -          ];
> +          CapabilityBoundingSet = "";

Why are you still having this then?
