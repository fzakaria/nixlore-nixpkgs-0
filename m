From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lely-core: init at 2.3.5
Date: Fri, 26 Sep 2025 23:53:29 +0000
Message-ID: <444393.rc2383691515@nixpkgs.nixlore.dev>
In-Reply-To: <444393.rc2372045560@nixpkgs.nixlore.dev>
References: <444393@nixpkgs.nixlore.dev> <444393.rc2372045560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444393#discussion_r2383691515
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lely-core/package.nix b/pkgs/by-name/le/lely-core/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  outputs = [
> +    "out"
> +    "dev"
> +    "lib"
> +  ];
> +
> +  meta = {
> +    description = "Lely core libraries";

Awesome, thanks! Just one follow-up nit (a single character), the [guidance](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md?rgh-link-date=2025-09-23T11%3A49%3A12Z#meta-attributes) also says:

> Not end with a period (or any punctuation for that matter).

🙈
