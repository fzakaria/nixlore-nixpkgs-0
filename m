From: "deade1e" <deade1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add tor transparent proxy option
Date: Mon, 04 May 2026 19:39:56 +0000
Message-ID: <515904.rc3184034086@nixpkgs.nixlore.dev>
In-Reply-To: <515904.rc3181851811@nixpkgs.nixlore.dev>
References: <515904@nixpkgs.nixlore.dev> <515904.rc3181851811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515904#discussion_r3184034086
X-GitHub-Login: deade1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tor.nix b/nixos/modules/services/networking/tor.nix
> @@ -0,0 +1,306 @@
> [...]
> +            meta mark @excluded_marks accept
> +
> +            skuid tor accept
> +
> +            ${lib.optionalString (cfg.client.clearnetProxy.enable)
> +
> +              "skuid squid accept"
> +            }

Removed blank line and formatted.
