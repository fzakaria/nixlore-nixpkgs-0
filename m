From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitmeter: add alternative to alias
Date: Sun, 05 Oct 2025 13:21:14 +0000
Message-ID: <448769.rc2404482921@nixpkgs.nixlore.dev>
In-Reply-To: <448769.rc2404464558@nixpkgs.nixlore.dev>
References: <448769@nixpkgs.nixlore.dev> <448769.rc2404464558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448769#discussion_r2404482921
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -527,7 +527,7 @@ mapAliases {
>    bitcoind-unlimited = throw "bitcoind-unlimited has been removed as it was broken and unmaintained"; # Added 2024-07-15
>    bird = throw "The bird alias was ambiguous and has been removed for the time being. Please explicitly choose bird2 or bird3."; # Added 2025-01-11
>    bisq-desktop = throw "bisq-desktop has been removed because OpenJFX 11 was removed"; # Added 2024-11-17
> -  bitmeter = throw "bitmeter has been removed because it relies on gtk2 and upstream is abandoned since 2006"; # Aded 2025-10-03
> +  bitmeter = throw "bitmeter has been removed because it relies on gtk2 and upstream is abandoned since 2006, use x42-meter instead."; # Aded 2025-10-03

I wouldn't have done better myself!
