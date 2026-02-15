From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-guest-oslogin: 20250821.00 -> 20260214.00
Date: Sun, 15 Feb 2026 06:55:20 +0000
Message-ID: <490517.rc2808662191@nixpkgs.nixlore.dev>
In-Reply-To: <490517.patch.ccb46ede6e67@nixpkgs.nixlore.dev>
References: <490517@nixpkgs.nixlore.dev> <490517.patch.ccb46ede6e67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490517#discussion_r2808662191
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-guest-oslogin/package.nix b/pkgs/by-name/go/google-guest-oslogin/package.nix
> @@ -40,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "MANDIR=$(out)/share/man"
>      "SYSTEMDDIR=$(out)/etc/systemd/system"
>      "PRESETDIR=$(out)/etc/systemd/system-preset"
> +    "GOOGLEUSERSDIR=$(out)/google-users.d" # A readme is installed to this directory

Why is this part of a simple bump ?
