From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrdudess: drop
Date: Mon, 14 Sep 2026 06:10:20 +0000
Message-ID: <563002.rc4002599053@nixpkgs.nixlore.dev>
In-Reply-To: <563002.patch.72bf1f99592a@nixpkgs.nixlore.dev>
References: <563002@nixpkgs.nixlore.dev> <563002.patch.72bf1f99592a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563002#discussion_r4002599053
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -375,6 +375,7 @@ mapAliases {
>    av-98 = throw "'av-98' has been removed because it has been broken since at least November 2024."; # Added 2025-10-03
>    avocode = throw "'avocode' has been removed as it was sunset in October 2023"; # Added 2026-05-27
>    avr-sim = throw "'avr-sim' has been removed as it was broken and unmaintained. Possible alternatives are 'simavr', SimulAVR and AVRStudio."; # Added 2025-05-31
> +  avrdudess = throw "'avrdudess' has been removed as it was broken and relies on gtk2"; # Added 2026-09-13

Broken how? Is it device programming that doesn't work? Because the GUI surely works here. (But yes, there's an error when closing the program, that it cannot write to /nix/store/...avrdudess.../config.xml.)
