From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/proton-vpn: Add module for splitting and Proton protocols
Date: Tue, 17 Nov 2026 07:56:53 +0000
Message-ID: <589141.c6942193462@nixpkgs.nixlore.dev>
In-Reply-To: <589141@nixpkgs.nixlore.dev>
References: <589141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589141#issuecomment-6942193462
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is an impl that uses systemd-networkd / wg-quick instead of network manager possible as well? Or way too complex?

The official Proton GUI and CLI currently use NetworkManager, so supporting them through networkd or wg-quick would require another connection backend upstream. This module configures the existing implementation. Maybe a request could be made on their repo's to support those and see what they say. You can already connect without NetworkManager using a downloaded Proton WireGuard configuration, but that is a separate setup with a different feature set.
