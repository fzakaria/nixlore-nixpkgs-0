From: "iclanzan" <iclanzan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Tue, 03 Feb 2026 15:41:38 +0000
Message-ID: <427528.c3842078057@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#issuecomment-3842078057
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks using the `iwd` NetworkManager backend in conjunction with `networking.wireless.networks`. I’ve been using this combination fine for the longest time. Now evaluation fails with:
```
       - You can not use networking.networkmanager with networking.wireless.networks.
       Except if you mark some interfaces as <literal>unmanaged</literal> by NetworkManager.
```
