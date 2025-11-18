From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uptime-kuma: 1.23.16 -> 2.0.2
Date: Tue, 18 Nov 2025 11:19:06 +0000
Message-ID: <455928.rc2537654347@nixpkgs.nixlore.dev>
In-Reply-To: <455928.rc2535158351@nixpkgs.nixlore.dev>
References: <455928@nixpkgs.nixlore.dev> <455928.rc2535158351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455928#discussion_r2537654347
X-GitHub-Login: diogotcorreia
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

Perhaps :thinking: I'm not familiar with darwin and don't own any device I can test with, so I'm leaving that as it is (it was already here before this PR)
