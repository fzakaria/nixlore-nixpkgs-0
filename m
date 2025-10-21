From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/traefik: refactor, add `plugins` option, add documentation
Date: Tue, 21 Oct 2025 11:48:30 +0000
Message-ID: <437073.rc2447858601@nixpkgs.nixlore.dev>
In-Reply-To: <437073.rc2446858686@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev> <437073.rc2446858686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073#discussion_r2447858601
X-GitHub-Login: SigmaSquadron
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

I am unsure as to why `extraFiles` was necessary before, so I didn't write a sentence for it. Is there a reason why you need it and can't just merge multiple definitions of `dynamic.settings`?
