From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Tue, 21 Oct 2025 06:34:50 +0000
Message-ID: <437073.rc2446858686@nixpkgs.nixlore.dev>
In-Reply-To: <437073.patch.5f0856c728c1@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev> <437073.patch.5f0856c728c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#discussion_r2446858686
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.md b/nixos/modules/services/web-servers/traefik.md
> @@ -0,0 +1,119 @@
> [...]
> +  declare the Traefik configuration directly in the NixOS configuration, using
> +  the usual Nix syntax.
> +
> +### Dynamic Configuration {#module-services-traefik-usage-dynamic}
> +
> +The dynamic configuration has a similar option set to the static configuration,
> +but it also has the {option}`services.traefik.dynamic.dir` option, which allows
> +you to define a directory containing several Traefik dynamic configuration files.

Huge props on all the documentation, I feel like this could be clarified a little. `extraFiles` should probably also be mentioned here. I can provide this section if you like.
