From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Wed, 28 Jan 2026 10:52:25 +0000
Message-ID: <480355.c3810577182@nixpkgs.nixlore.dev>
In-Reply-To: <480355@nixpkgs.nixlore.dev>
References: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3810577182
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The initial motivation was to add a nixosTest for 802.1x as this is
currently not tested to prevent future breakage.

It would be a very useful thing to have. Ping me if you do end up making a PR.

> NetworkManager could read that path instead and then send the data to wpa_supplicant using dbus, binary instead

It sounds like a good idea. If the dbus interface already supports inline files, it also should't be too difficult to do.
