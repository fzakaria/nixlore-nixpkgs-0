From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: 2.8.4 -> 2.8.5
Date: Thu, 29 Oct 2026 01:18:11 +0000
Message-ID: <537685.rc4407760536@nixpkgs.nixlore.dev>
In-Reply-To: <537685.patch.1648e62c7030@nixpkgs.nixlore.dev>
References: <537685@nixpkgs.nixlore.dev> <537685.patch.1648e62c7030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537685#discussion_r4407760536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nut/package.nix b/pkgs/by-name/nu/nut/package.nix
> @@ -73,12 +74,15 @@ stdenv.mkDerivation (finalAttrs: {
>        libmodbus = "${modbus}/lib";
>        netsnmp = "${net-snmp.lib}/lib";
>      })
> +    # Vendored until https://github.com/networkupstools/nut/pull/3499 merges upstream

```suggestion
    # https://github.com/networkupstools/nut/pull/3499 , but does not apply cleanly 
```
