From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 7.90.0 -> 8.0.0
Date: Thu, 26 Feb 2026 18:08:36 +0000
Message-ID: <494253.rc2860562384@nixpkgs.nixlore.dev>
In-Reply-To: <494253.rc2860538556@nixpkgs.nixlore.dev>
References: <494253@nixpkgs.nixlore.dev> <494253.rc2860538556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494253#discussion_r2860562384
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -163,15 +163,15 @@ stdenv.mkDerivation (finalAttrs: {
>      fetcherVersion = 1;
>      hash =
>        if withAppleEmojis then
> -        "sha256-sXDAAbrRFgOT+wRZqHAjEudmcUdBEbpkPWJpiB+MqDw="
> +        "sha256-XNXUKAZPBFtqLe3rvS8KwzefkyDT2vBIkmzQSMPbPyY="
>        else
> -        "sha256-uEXm4lFTJ7U9I/I1UiETy1fIHzAPP7tr9SsPQ5lWsFw=";
> +        "sha256-vMdflxD6DTznu9NVDYMEBGCrSWa6hIxpY+OkQu6JKnE=";

I could give updating the fetcher version a shot as there have been some issues with the hashes changing per system on older versions.
