From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uptime-kuma: 1.23.16 -> 2.0.2
Date: Mon, 17 Nov 2025 18:43:35 +0000
Message-ID: <455928.rc2535158351@nixpkgs.nixlore.dev>
In-Reply-To: <455928@nixpkgs.nixlore.dev>
References: <455928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455928#discussion_r2535158351
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/uptime-kuma/default.nix b/pkgs/servers/monitoring/uptime-kuma/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +      meta = {
> +        description = "Fancy self-hosted monitoring tool";
> +        mainProgram = "uptime-kuma-server";
> +        homepage = "https://github.com/louislam/uptime-kuma";
> +        changelog = "https://github.com/louislam/uptime-kuma/releases/tag/${finalAttrs.version}";
> +        license = lib.licenses.mit;
> +        maintainers = with lib.maintainers; [ julienmalka ];
> +        # FileNotFoundError: [Errno 2] No such file or directory: 'xcrun'

Maybe we can add xcbuild to fix that but not a priority.
