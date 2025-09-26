From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lely-core: init at 2.3.5
Date: Fri, 26 Sep 2025 19:08:10 +0000
Message-ID: <444393.rc2383255020@nixpkgs.nixlore.dev>
In-Reply-To: <444393.rc2372073639@nixpkgs.nixlore.dev>
References: <444393@nixpkgs.nixlore.dev> <444393.rc2372073639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444393#discussion_r2383255020
X-GitHub-Login: AiyionPrime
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

The latter, I think. 2.3.3 does inform about a change in lely-util.
