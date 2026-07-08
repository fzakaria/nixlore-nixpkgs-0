From: "0xB10C" <0xB10C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 31.0 -> 31.1
Date: Wed, 08 Jul 2026 15:43:10 +0000
Message-ID: <539651.rc3545349932@nixpkgs.nixlore.dev>
In-Reply-To: <539651.patch.9539e138083d@nixpkgs.nixlore.dev>
References: <539651@nixpkgs.nixlore.dev> <539651.patch.9539e138083d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539651#discussion_r3545349932
X-GitHub-Login: 0xB10C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitcoin/package.nix b/pkgs/by-name/bi/bitcoin/package.nix
> @@ -28,10 +28,9 @@
>    builderKeys ? [
>      "152812300785C96444D3334D17565732E08E5E41" # achow101.gpg
>      "9EDAFF80E080659604F4A76B2EBB056FD847F8A7" # Emzy.gpg
> -    # "6B002C6EA3F91B1B0DF0C9BC8F617F1200A6D25C" # glozow.gpg (not signed 31.0)

dropping @glozow as she stepped back from Bitcoin Core development and I don't think she'll be signing GUIX releases again anytime soon...
