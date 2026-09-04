From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dnsglobe: init at 0.5.0
Date: Fri, 04 Sep 2026 15:36:25 +0000
Message-ID: <559938.rc3935542504@nixpkgs.nixlore.dev>
In-Reply-To: <559938.patch.bb7c86d16c87@nixpkgs.nixlore.dev>
References: <559938@nixpkgs.nixlore.dev> <559938.patch.bb7c86d16c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559938#discussion_r3935542504
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnsglobe/package.nix b/pkgs/by-name/dn/dnsglobe/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Global DNS propagation checker TUI — watch a DNS record propagate across public resolvers worldwide, on a world map in your terminal";
> +    homepage = "https://github.com/514-labs/dnsglobe";
> +    changelog = "https://github.com/514-labs/dnsglobe/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = [];

all new packages require a maintainer. add yourself or find a willing adopter.
