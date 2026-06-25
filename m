From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freescout: init at 1.8.225
Date: Thu, 25 Jun 2026 16:19:13 +0000
Message-ID: <535307.rc3475932825@nixpkgs.nixlore.dev>
In-Reply-To: <535307.patch.6814d230d792@nixpkgs.nixlore.dev>
References: <535307@nixpkgs.nixlore.dev> <535307.patch.6814d230d792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535307#discussion_r3475932825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/freescout/integration.nix b/nixos/tests/freescout/integration.nix
> @@ -0,0 +1,212 @@
> [...]
> +
> +  nodes = {
> +    # This may lead to duplicate tests, but ensures that
> +    # it's always tested on the current default version
> +    # even if the tests are not updated
> +    freescout_pgsql_default = mkNode "pgsql" "php";
> +    freescout_pgsql_php82 = mkNode "pgsql" "php82";
> +    freescout_pgsql_php83 = mkNode "pgsql" "php83";

I don't think there is much value testing all possible php package versions.
