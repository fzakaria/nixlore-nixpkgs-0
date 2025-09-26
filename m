From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lely-core: init at 2.3.5
Date: Fri, 26 Sep 2025 18:58:17 +0000
Message-ID: <444393.rc2383236780@nixpkgs.nixlore.dev>
In-Reply-To: <444393.rc2372055180@nixpkgs.nixlore.dev>
References: <444393@nixpkgs.nixlore.dev> <444393.rc2372055180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444393#discussion_r2383236780
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lely-core/package.nix b/pkgs/by-name/le/lely-core/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    "out"
> +    "dev"
> +    "lib"
> +  ];
> +
> +  meta = {
> +    description = "Lely core libraries";
> +    homepage = "https://opensource.lely.com/canopen/";

Lely implements CANopen in this repo.
More specifically it does it in the two libraries `liblely-co` and `liblely-coapp`.
In total seven libraries assemble the lely core libraries.

As this packages more than what's necessary to implement CANopen I'd stick with what lely did before in ConanCenter and Vcpkg and call this `lely-core` :)
