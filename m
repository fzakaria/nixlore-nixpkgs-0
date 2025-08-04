From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opkssh: init service
Date: Mon, 04 Aug 2025 17:15:49 +0000
Message-ID: <426493.rc2252132936@nixpkgs.nixlore.dev>
In-Reply-To: <426493.rc2247065725@nixpkgs.nixlore.dev>
References: <426493@nixpkgs.nixlore.dev> <426493.rc2247065725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426493#discussion_r2252132936
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/opkssh/opkssh.nix b/nixos/modules/services/networking/opkssh/opkssh.nix
> @@ -0,0 +1,171 @@
> [...]
> +            clientId = mkOption {
> +              type = types.str;
> +              description = "OAuth client ID";
> +            };
> +
> +            lifetime = mkOption {
> +              type = types.str;
> +              default = "24h";

If the options are limited by opkssh an enum of the options would be nice.
With that section of the docs saying `24h` default I think that's fine to keep.
