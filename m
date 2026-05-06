From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] home-assistant: 2026.4.4 -> 2026.5.0
Date: Wed, 06 May 2026 18:42:42 +0000
Message-ID: <517365.rc3196693539@nixpkgs.nixlore.dev>
In-Reply-To: <517365.patch.77ea1bd3ec4e@nixpkgs.nixlore.dev>
References: <517365@nixpkgs.nixlore.dev> <517365.patch.77ea1bd3ec4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517365#discussion_r3196693539
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -4809,10 +4855,6 @@
>      "picotts" =
>        ps: with ps; [
>        ];
> -    "pilight" =
> -      ps: with ps; [
> -        pilight

Maybe we can drop pilight
