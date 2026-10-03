From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Sat, 03 Oct 2026 22:58:11 +0000
Message-ID: <564752.rc4175277457@nixpkgs.nixlore.dev>
In-Reply-To: <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev> <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4175277457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.md b/nixos/modules/services/networking/nordvpn.md
> @@ -61,5 +61,19 @@ Additionally, if you prefer to use the friendly GUI,
> [...]
> +nordvpn set meshnet on
> +nordvpn mesh peer list
> +```
> +
> +Peer hostnames (e.g. `some-peer.nord`) do not resolve, since that would
> +otherwise require making `/etc/hosts` writable, conflicting with NixOS's
> +usual immutable, declarative `/etc`; connect to peers by their meshnet IP
> +instead.

```suggestion
Peer hostnames (e.g. `some-peer.nord`) do not resolve, since that would
require making `/etc/hosts` writable, which conflicts with NixOS's
declarative `/etc`. As a workaround you can connect to peers by their meshnet IP
instead.
```
