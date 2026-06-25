From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Thu, 25 Jun 2026 17:33:11 +0000
Message-ID: <535319.rc3476389839@nixpkgs.nixlore.dev>
In-Reply-To: <535319.patch.54382a56eac8@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.patch.54382a56eac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r3476389839
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -496,489 +655,320 @@ in
> [...]
> +              converter 0 attrList;
> +
> +            linkNotificationPlugin = name: {
> +              name = "${config_paths.plugin_dir}/notification-${name}";
> +              value."C+".argument = "${cfg.package}/bin/notification-${name}";
> +            }
> +
> +            ;

i think this is a formatting error
