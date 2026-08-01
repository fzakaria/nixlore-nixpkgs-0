From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modular-services: only emit ExecReload when there is a reload command
Date: Sat, 01 Aug 2026 22:40:04 +0000
Message-ID: <548052.rc3696825438@nixpkgs.nixlore.dev>
In-Reply-To: <548052.patch.1309adc7f34a@nixpkgs.nixlore.dev>
References: <548052@nixpkgs.nixlore.dev> <548052.patch.1309adc7f34a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548052#discussion_r3696825438
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/system-services-compliance.nix b/nixos/tests/system-services-compliance.nix
> @@ -81,6 +81,16 @@ let
>              process.reloadSignal = "HUP";
>            };
>          }).config.systemd.services;
> +
> +      # A service setting `ExecReload` through the systemd escape hatch, without
> +      # any `process.reloadCommand` of its own. This is the php-fpm shape.

Let's keep it on topic and not make undue claims.

```suggestion
      # any `process.reloadCommand` of its own.
```
