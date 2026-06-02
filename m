From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services/networking/wpa_supplicant.nix: failed chown due to Read-only file system
Date: Tue, 02 Jun 2026 12:33:14 +0000
Message-ID: <526488.c4602406306@nixpkgs.nixlore.dev>
In-Reply-To: <526488@nixpkgs.nixlore.dev>
References: <526488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526488#issuecomment-4602406306
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, wpa_supplicant.conf has been explicitely deprecated. So, if I understand your setup, you should have just renamed it to imperative.conf, not put into `extraConfigFiles`.

I considered that, but it seemed like an odd name since I don't update the file "imperatively" (at least, no more imperatively than my nixos configuration).

... I have to say, my attitude is generally "I don't understand why this is deprecated and see only costs and not much benefit to switching to native NixOS config". For example, currently when I add a new network I just need to restart the systemd service, not do a full `nixos-rebuild switch`. (In particular, sometimes the latter seems to insist on already having an internet connection!)
