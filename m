From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] home-assistant: 2026.3.4 -> 2026.4.0
Date: Tue, 31 Mar 2026 21:02:24 +0000
Message-ID: <504899.rc3018388309@nixpkgs.nixlore.dev>
In-Reply-To: <504899.rc3018381919@nixpkgs.nixlore.dev>
References: <504899@nixpkgs.nixlore.dev> <504899.rc3018381919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504899#discussion_r3018388309
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -1365,13 +1402,6 @@
>      "duckdns" =
>        ps: with ps; [
>        ];
> -    "duke_energy" =
> -      ps: with ps; [
> -        aiodukeenergy

It's still used by an (unpackaged) custom component: https://github.com/hunterjm/ha-dukeenergy
