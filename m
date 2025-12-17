From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkdns: init at 0.7.1
Date: Wed, 17 Dec 2025 10:22:05 +0000
Message-ID: <471386.rc2626455468@nixpkgs.nixlore.dev>
In-Reply-To: <471386.rc2624105560@nixpkgs.nixlore.dev>
References: <471386@nixpkgs.nixlore.dev> <471386.rc2624105560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471386#discussion_r2626455468
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkdns/package.nix b/pkgs/by-name/pk/pkdns/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "pkdns";
> +    rev = "v${version}";
> +    hash = "sha256-2bLOl4xDSoNwmGzaaGVmjlzifJjftRID5iSof4D/SfU=";
> +  };
> +
> +  cargoHash = "sha256-sbJb+rdrabmbHsv9ijc/APvTtRrZHSrgAlSPzYrgLTc=";
> +
> +  doCheck = false;

i think disabling only the network-dependant tests with `--skip` is a better idea. in case you'd rather not maintain that, at least add a comment above `doCheck = false;` explaining the situation
