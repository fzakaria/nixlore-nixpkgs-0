From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Sun, 25 Jan 2026 10:09:21 +0000
Message-ID: <480355.c3796384881@nixpkgs.nixlore.dev>
In-Reply-To: <480355@nixpkgs.nixlore.dev>
References: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3796384881
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, extract from the [official wiki](https://wiki.nixos.org/wiki/Eduroam), which seems to put the certificates in /etc/ssl/certs/eduroam/cert.pem (for networkmanager)

/etc/ssl/certs should work, because the entire /etc is whitelisted.
