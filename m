From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ortie: init at 2.1.0
Date: Wed, 12 Aug 2026 22:30:49 +0000
Message-ID: <551635.rc3770823111@nixpkgs.nixlore.dev>
In-Reply-To: <551635.rc3770819772@nixpkgs.nixlore.dev>
References: <551635@nixpkgs.nixlore.dev> <551635.rc3770819772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551635#discussion_r3770823111
X-GitHub-Login: soywod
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

Nice catch… sorry!
