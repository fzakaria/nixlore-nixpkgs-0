From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mautrix-meta: add new instagram mode, fix tests
Date: Thu, 06 Aug 2026 19:34:14 +0000
Message-ID: <549465.rc3731451959@nixpkgs.nixlore.dev>
In-Reply-To: <549465.patch.61c0c7acdb6a@nixpkgs.nixlore.dev>
References: <549465@nixpkgs.nixlore.dev> <549465.patch.61c0c7acdb6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549465#discussion_r3731451959
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/mautrix-meta-postgres.nix b/nixos/tests/matrix/mautrix-meta-postgres.nix
> @@ -90,12 +90,20 @@ in
> [...]
> +              allow = false;
> +              default = false;
> +              require = false;
> +            };
> +
> +            database = {
> +              type = "postgres";
> +              uri = "postgres:///mautrix-meta-instagram?host=/var/run/postgresql";

I know, it was like this before, but why do we use "mautrix-meta-instagram"?
