From: "ScottCowe" <ScottCowe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itm-decode: init at 0.8.0
Date: Fri, 10 Jul 2026 11:42:45 +0000
Message-ID: <487611.rc3558618641@nixpkgs.nixlore.dev>
In-Reply-To: <487611.rc3552125701@nixpkgs.nixlore.dev>
References: <487611@nixpkgs.nixlore.dev> <487611.rc3552125701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487611#discussion_r3558618641
X-GitHub-Login: ScottCowe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itm-decode/package.nix b/pkgs/by-name/it/itm-decode/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    owner = "rtic-scope";
> +    repo = "itm";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-VYRTh3ClQ1JeKfkEmE63NzMbr22wP9sKQurwkRZiVZI=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

No
