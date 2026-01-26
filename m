From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drasl: init at 3.4.2
Date: Mon, 26 Jan 2026 10:26:18 +0000
Message-ID: <480696.rc2727078475@nixpkgs.nixlore.dev>
In-Reply-To: <480696.rc2721944842@nixpkgs.nixlore.dev>
References: <480696@nixpkgs.nixlore.dev> <480696.rc2721944842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480696#discussion_r2727078475
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drasl.nix b/nixos/modules/services/web-apps/drasl.nix
> @@ -0,0 +1,173 @@
> [...]
> +                        }
> +                      else
> +                        filterAttrs x
> +                    ) cfg.settings.RegistrationOIDC;
> +                  }
> +              );
> +            in
> +            "${lib.getExe cfg.package} -config ${settings}";

Thanks, fixed.
