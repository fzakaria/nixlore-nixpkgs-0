From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: force 90 days expiration
Date: Mon, 19 Jan 2026 16:48:24 +0000
Message-ID: <481094.rc2705516929@nixpkgs.nixlore.dev>
In-Reply-To: <481094.patch.5bf1a6f4c979@nixpkgs.nixlore.dev>
References: <481094@nixpkgs.nixlore.dev> <481094.patch.5bf1a6f4c979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481094#discussion_r2705516929
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/force-90-days-expiration.patch b/pkgs/by-name/si/signal-desktop/force-90-days-expiration.patch
> @@ -0,0 +1,28 @@
> [...]
> +@@ -70,9 +70,7 @@ export function hasBuildExpired({
> +     return true;
> +   }
> + 
> +-  const safeExpirationMs = autoDownloadUpdate
> +-    ? NINETY_ONE_DAYS
> +-    : THIRTY_ONE_DAYS;
> ++  const safeExpirationMs = NINETY_ONE_DAYS;

This part of the patch seems fine.
