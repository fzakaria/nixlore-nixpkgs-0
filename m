From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: choose caldav_2 in component updater
Date: Sun, 31 May 2026 13:58:03 +0000
Message-ID: <526308.rc3330319644@nixpkgs.nixlore.dev>
In-Reply-To: <526308.rc3330312874@nixpkgs.nixlore.dev>
References: <526308@nixpkgs.nixlore.dev> <526308.rc3330312874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526308#discussion_r3330319644
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/update-component-packages.py b/pkgs/servers/home-assistant/update-component-packages.py
> @@ -40,6 +40,7 @@
>  # following can be used to choose the correct one
>  PKG_PREFERENCES = {
>      "av": "av",
> +    "caldav": "caldav_2",

They're the same derivation, so right now it won't matter, but I agree that using the unversioned, overridden attribute would have been more future proof.
