From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrdudess: drop
Date: Mon, 14 Sep 2026 07:41:30 +0000
Message-ID: <563002.rc4003086801@nixpkgs.nixlore.dev>
In-Reply-To: <563002.rc4002599053@nixpkgs.nixlore.dev>
References: <563002@nixpkgs.nixlore.dev> <563002.rc4002599053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563002#discussion_r4003086801
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -375,6 +375,7 @@ mapAliases {
>    av-98 = throw "'av-98' has been removed because it has been broken since at least November 2024."; # Added 2025-10-03
>    avocode = throw "'avocode' has been removed as it was sunset in October 2023"; # Added 2026-05-27
>    avr-sim = throw "'avr-sim' has been removed as it was broken and unmaintained. Possible alternatives are 'simavr', SimulAVR and AVRStudio."; # Added 2025-05-31
> +  avrdudess = throw "'avrdudess' has been removed as it was broken and relies on gtk2"; # Added 2026-09-13

odd, well that's something at least, I'll drop the broken note since the gtk2 part is more pressing anyway though
