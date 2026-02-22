From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpd: drop
Date: Sun, 22 Feb 2026 20:54:45 +0000
Message-ID: <493120.rc2838496961@nixpkgs.nixlore.dev>
In-Reply-To: <493120.patch.cb55a40cc154@nixpkgs.nixlore.dev>
References: <493120@nixpkgs.nixlore.dev> <493120.patch.cb55a40cc154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493120#discussion_r2838496961
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1993,6 +1993,7 @@ mapAliases {
>    wakatime = throw "'wakatime' has been renamed to/replaced by 'wakatime-cli'"; # Converted to throw 2025-10-27
>    wapp = throw "'wapp' has been renamed to/replaced by 'tclPackages.wapp'"; # Converted to throw 2025-10-27
>    warmux = throw "'warmux' has been removed as it is unmaintained and broken"; # Added 2025-11-03
> +  warpd = throw "'warpd' has been removed as it is unmaintained"; # Added 2026-02-22

It's probably good to mention that it has been unmaintained upstream, not just in `nixpkgs`.
