From: "stevenroose" <stevenroose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] bitcoin: 30.2 -> 31.0
Date: Fri, 24 Apr 2026 15:30:20 +0000
Message-ID: <512820.rc3138705366@nixpkgs.nixlore.dev>
In-Reply-To: <512820.patch.110057d1500a@nixpkgs.nixlore.dev>
References: <512820@nixpkgs.nixlore.dev> <512820.patch.110057d1500a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512820#discussion_r3138705366
X-GitHub-Login: stevenroose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin/default.nix b/pkgs/applications/blockchains/bitcoin/default.nix
> @@ -30,10 +30,10 @@
> [...]
>      "9EDAFF80E080659604F4A76B2EBB056FD847F8A7" # Emzy.gpg
> -    # "6B002C6EA3F91B1B0DF0C9BC8F617F1200A6D25C" # glozow.gpg (not signed 30.2)
> +    # "6B002C6EA3F91B1B0DF0C9BC8F617F1200A6D25C" # glozow.gpg (not signed 31.0)
>      "D1DBF2C4B96F2DEBF4C16654410108112E7EA81F" # hebasto.gpg
> -    # "71A3B16735405025D447E8F274810B012346C9A6" # laanwj.gpg (not signed 30.2)
> -    # "67AA5B46E7AF78053167FE343B8F814A784218F8" # willcl-ark.gpg (not signed 30.2)
> +    # "71A3B16735405025D447E8F274810B012346C9A6" # laanwj.gpg (not signed 31.0)
> +    "67AA5B46E7AF78053167FE343B8F814A784218F8"

Why did you remove the comment that this is Will's? (I know this is a backport, just curious.)
