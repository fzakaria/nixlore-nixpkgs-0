From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 31.1 -> 32.1
Date: Thu, 29 Oct 2026 13:48:18 +0000
Message-ID: <580510.rc4413128384@nixpkgs.nixlore.dev>
In-Reply-To: <580510.patch.bc89054888e9@nixpkgs.nixlore.dev>
References: <580510@nixpkgs.nixlore.dev> <580510.patch.bc89054888e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580510#discussion_r4413128384
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitcoin/package.nix b/pkgs/by-name/bi/bitcoin/package.nix
> @@ -27,8 +27,8 @@
>    # The list can be found at https://github.com/bitcoin-core/guix.sigs/tree/main/builder-keys
>    builderKeys ? [
>      "152812300785C96444D3334D17565732E08E5E41" # achow101.gpg
> -    "9EDAFF80E080659604F4A76B2EBB056FD847F8A7" # Emzy.gpg
> -    "D1DBF2C4B96F2DEBF4C16654410108112E7EA81F" # hebasto.gpg
> +    # "9EDAFF80E080659604F4A76B2EBB056FD847F8A7" # Emzy.gpg (not signed 32.1)
> +    # "D1DBF2C4B96F2DEBF4C16654410108112E7EA81F" # hebasto.gpg (not signed 32.1)
>      # "71A3B16735405025D447E8F274810B012346C9A6" # laanwj.gpg (not signed 31.1)

what about laanwj?

did they sign 32.1?

if yes, let's uncomment the key; if not, let's change the comment to read 32.1
