From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: improve handling of dropped default value for `settings.secret_key`
Date: Mon, 23 Feb 2026 13:36:37 +0000
Message-ID: <492770.rc2840906703@nixpkgs.nixlore.dev>
In-Reply-To: <492770@nixpkgs.nixlore.dev>
References: <492770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492770#discussion_r2840906703
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -139,6 +139,10 @@
>  
>  - Ethercalc and its associated module have been removed, as the package is unmaintained and cannot be installed from source with npm now.
>  
> +- [`services.grafana.settings.security.secret_key`](#opt-services.grafana.settings.security.secret_key) doesn't have a
> +  default value anymore. Please generate your own key.
> +  See the [upstream docs](https://grafana.com/docs/grafana/latest/setup-grafana/configure-grafana/#secret_key) for further information.
> +

Interesting that this *only* fails on the aarch64-linux builder. Presumably this should go to the [NixOS manual](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2605.section.md) instead?
