From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] indilib: 2.2.0 -> 2.2.4.2; indi-3rdparty: 2.2.0 -> 2.2.4
Date: Thu, 06 Aug 2026 16:29:38 +0000
Message-ID: <548533.rc3730494946@nixpkgs.nixlore.dev>
In-Reply-To: <548533.rc3708308383@nixpkgs.nixlore.dev>
References: <548533@nixpkgs.nixlore.dev> <548533.rc3708308383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548533#discussion_r3730494946
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/default.nix b/pkgs/development/libraries/science/astronomy/indilib/default.nix
> @@ -23,35 +27,40 @@
> [...]
>      owner = "indilib";
>      repo = "indi";
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-XTb+etafMRTP/Arb087s+kZoqFT50RT1fpVDeHaGdmY=";
> +    hash = "sha256-J/zOS5JiZ1WqcVyXBPSTBi/vX1E6haMAWqBB8rkOVto=";
>    };
>  
> +  patches = [ ./01-fix-gcc-warnings.patch ];

https://github.com/indilib/indi/pull/2461
Linked the upstream PR in a comment as well
