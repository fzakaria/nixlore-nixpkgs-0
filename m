From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moonshine: use SupplementaryGroups for input and uinput groups
Date: Thu, 10 Dec 2026 12:23:57 +0000
Message-ID: <600044.rc4872217187@nixpkgs.nixlore.dev>
In-Reply-To: <600044.patch.3fde3f9bcc13@nixpkgs.nixlore.dev>
References: <600044@nixpkgs.nixlore.dev> <600044.patch.3fde3f9bcc13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600044#discussion_r4872217187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -167,22 +167,22 @@ in
> [...]
> +            ""
> +            "${lib.getExe' cfg.package "start-moonshine.sh"} ${configFile}"
> +          ];
> +          SupplementaryGroups = [
> +            "input"
> +            "uinput"
> +          ];
> +        };

Did you test that with a controller? Because for me it did not work.

I can later test it, if I do not forget.
