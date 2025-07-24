From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] nixos/systemd: convert extraConfig to rfc 42
Date: Thu, 24 Jul 2025 16:40:37 +0000
Message-ID: <426692.rc2229018901@nixpkgs.nixlore.dev>
In-Reply-To: <426692.patch.fad6dbb9e676@nixpkgs.nixlore.dev>
References: <426692@nixpkgs.nixlore.dev> <426692.patch.fad6dbb9e676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426692#discussion_r2229018901
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -406,20 +407,16 @@ in
> [...]
> +        freeformType = types.attrsOf unitOption;
> +      };
> +      example = {
> +        DefaultLimitCORE = "infinity";
> +      };
>        description = ''
> -        Extra config options for systemd. See {manpage}`systemd-system.conf(5)` man page
> +        Options for the global systemd config. See {manpage}`systemd-system.conf(5)` man page

```suggestion
        Options for the global systemd service manager. See {manpage}`systemd-system.conf(5)` man page
```
