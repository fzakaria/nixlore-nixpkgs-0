From: "cprice11" <cprice11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networkmanager: cannot connect to WPA-EAP Wi-Fi due to /etc/ssl/certs/ca-bundle.crt being "invalid"
Date: Tue, 03 Mar 2026 19:28:32 +0000
Message-ID: <476757.c3993078937@nixpkgs.nixlore.dev>
In-Reply-To: <476757@nixpkgs.nixlore.dev>
References: <476757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476757#issuecomment-3993078937
X-GitHub-Login: cprice11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be a NetworkManager issue. Look at what version you're on `NetworkManager -V`. If you are on `1.54.3` (I am too) the issue is likely related to this [NetworkManager - Issues #1849](https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/issues/1849)

The issue above affects all versions of NetworkManager from `1.54.3` on (including the version in unstable `1.56.0`).
