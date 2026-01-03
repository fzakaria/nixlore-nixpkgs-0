From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: 30.0 -> 30.1
Date: Sat, 03 Jan 2026 10:06:29 +0000
Message-ID: <476387.rc2658837402@nixpkgs.nixlore.dev>
In-Reply-To: <476387.patch.c9ccd15a6742@nixpkgs.nixlore.dev>
References: <476387@nixpkgs.nixlore.dev> <476387.patch.c9ccd15a6742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476387#discussion_r2658837402
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin/default.nix b/pkgs/applications/blockchains/bitcoin/default.nix
> @@ -30,9 +30,16 @@
>    builderKeys ? [
>      "152812300785C96444D3334D17565732E08E5E41" # achow101.gpg
>      "9EDAFF80E080659604F4A76B2EBB056FD847F8A7" # Emzy.gpg
> -    "71A3B16735405025D447E8F274810B012346C9A6" # laanwj.gpg
> -    "6B002C6EA3F91B1B0DF0C9BC8F617F1200A6D25C" # glozow.gpg

please keep glozow but comment her out
