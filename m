From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ortie: init at 2.1.0
Date: Wed, 12 Aug 2026 22:30:09 +0000
Message-ID: <551635.rc3770819772@nixpkgs.nixlore.dev>
In-Reply-To: <551635.patch.df40e64d8773@nixpkgs.nixlore.dev>
References: <551635@nixpkgs.nixlore.dev> <551635.patch.df40e64d8773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551635#discussion_r3770819772
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/ortie/package.nix b/pkgs/by-name/or/ortie/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +      mit
> +    ];
> +    maintainers =
> +      with lib.maintainers;
> +      OR [
> +        soywod
> +        bobberb
> +      ];

I think you meant to modify `meta.licenses`.
