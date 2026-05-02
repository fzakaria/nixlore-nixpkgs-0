From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gridcoin-research: 5.4.9.0 -> 5.5.0.0
Date: Sat, 02 May 2026 18:42:50 +0000
Message-ID: <506438.rc3177061369@nixpkgs.nixlore.dev>
In-Reply-To: <506438.patch.f6498328fca8@nixpkgs.nixlore.dev>
References: <506438@nixpkgs.nixlore.dev> <506438.patch.f6498328fca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506438#discussion_r3177061369
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gridcoin-research/package.nix b/pkgs/by-name/gr/gridcoin-research/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    (lib.cmakeBool "USE_QT6" withGui)
> +    (lib.cmakeBool "USE_DBUS" withDbus)
> +    (lib.cmakeBool "ENABLE_QRENCODE" withQrencode)
> +    (lib.cmakeBool "ENABLE_UPNP" withUpnp)
> +    (lib.cmakeBool "DEFAULT_UPNP" withUpnp)
> +  ];
> +
> +  enableParallelBuilding = true;

Enabled automatically by cmake hook
```suggestion
```
