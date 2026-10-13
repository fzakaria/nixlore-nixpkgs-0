From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: add dbus config for avahi
Date: Tue, 13 Oct 2026 15:37:34 +0000
Message-ID: <548066.rc4260730899@nixpkgs.nixlore.dev>
In-Reply-To: <548066.rc3876794369@nixpkgs.nixlore.dev>
References: <548066@nixpkgs.nixlore.dev> <548066.rc3876794369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548066#discussion_r4260730899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/snapserver.nix b/nixos/modules/services/audio/snapserver.nix
> @@ -255,6 +256,24 @@ in
>        ]
>        ++ lib.optional (cfg.openFirewall && cfg.settings.tcp-control.enabled) cfg.settings.tcp-control.port
>        ++ lib.optional (cfg.openFirewall && cfg.settings.http.enabled) cfg.settings.http.port;
> +
> +    users.groups.avahi-snapserver = { };
> +
> +    # Add D-Bus policy for avahi

```suggestion
    # Add D-Bus policy for avahi
    # based on https://github.com/avahi/avahi/blob/master/avahi-daemon/avahi-dbus.conf.in
```
