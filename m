From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/networking: add eap tests
Date: Wed, 28 Jan 2026 17:31:54 +0000
Message-ID: <484773.rc2737745048@nixpkgs.nixlore.dev>
In-Reply-To: <484773.patch.7fdbf426c3a7@nixpkgs.nixlore.dev>
References: <484773@nixpkgs.nixlore.dev> <484773.patch.7fdbf426c3a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484773#discussion_r2737745048
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/networkmanager.nix b/nixos/tests/networking/networkmanager.nix
> @@ -180,6 +179,102 @@ let
> [...]
> +                client-cert = toBase64Blob ./assets/eap/client1.cert;
> +                private-key = toBase64Blob ./assets/eap/client1.key;
> +                private-key-password-flags = "4";
> +              };
> +            };
> +            networking.wireless = {
> +              # it is a bit unfortunate that wpa-supplicant is equated with
> +              # `wireless` when it also works for wired connections

Well, there is `networking.supplicant` for wired 802.1X specifically. I have never used it, though.
