From: "bloominstrong" <bloominstrong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] openvpn: 2.6.14 -> 2.6.19
Date: Sat, 04 Apr 2026 12:44:56 +0000
Message-ID: <506535.c4187066027@nixpkgs.nixlore.dev>
In-Reply-To: <506535@nixpkgs.nixlore.dev>
References: <506535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506535#issuecomment-4187066027
X-GitHub-Login: bloominstrong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506535`
Commit: `d60c7cb9857dd4fdb4556b94bb268c61aba0c896`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mullvad

  :white_check_mark: 27 packages built:

- CuboCore.coretoppings
- amnezia-vpn
- calyx-vpn
- connman
- connman-gtk
- connmanFull
- connman_dmenu
- crowbar
- crowbar.dist
- eddie
- htb-toolkit
- ivpn-service
- ivpn-ui
- kdePackages.plasma-mobile
- kdePackages.plasma-mobile.debug
- kdePackages.plasma-mobile.dev
- kdePackages.plasma-mobile.devtools
- kdePackages.plasma-nm
- kdePackages.plasma-nm.debug
- kdePackages.plasma-nm.dev
- kdePackages.plasma-nm.devtools
- namespaced-openvpn
- networkmanager-openvpn
- openvpn
- openvpn-auth-ldap
- pritunl-client
- riseup-vpn

mullvad fails because commit defb7aac253468fd5b21506fb2128b48e4c86ae7 was not backported. openvpn will not work with mullvad since janurary anyway so I guess that needs a manual backport before this lands.
