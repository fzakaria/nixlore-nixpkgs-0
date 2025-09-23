From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lely-core: init at 2.3.5
Date: Tue, 23 Sep 2025 11:59:56 +0000
Message-ID: <444393.rc2372073639@nixpkgs.nixlore.dev>
In-Reply-To: <444393.patch.d2d20b91c809@nixpkgs.nixlore.dev>
References: <444393@nixpkgs.nixlore.dev> <444393.patch.d2d20b91c809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444393#discussion_r2372073639
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lely-core/package.nix b/pkgs/by-name/le/lely-core/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    "dev"
> +    "lib"
> +  ];
> +
> +  meta = {
> +    description = "Lely core libraries";
> +    homepage = "https://opensource.lely.com/canopen/";
> +    changelog = "https://opensource.lely.com/canopen/release/v${finalAttrs.version}/";

Does this changelog relate to the CANOpen project as a whole or the lely-core library specifically?

If the former, do they ever actually post core library changes at this changelog? If not, it may be more confusing to include it than omit it.
