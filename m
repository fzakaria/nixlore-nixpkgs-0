From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Add comment explaining expiration date
Date: Mon, 31 Aug 2026 01:13:01 +0000
Message-ID: <558172.rc3891104434@nixpkgs.nixlore.dev>
In-Reply-To: <558172.rc3890761252@nixpkgs.nixlore.dev>
References: <558172@nixpkgs.nixlore.dev> <558172.rc3890761252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558172#discussion_r3891104434
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -197,6 +197,7 @@ stdenv.mkDerivation (finalAttrs: {
>    env = {
>      ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
>      SIGNAL_ENV = "production";
> +    # Signal hardcodes a expiration date for releases, to not let you send messages from versions older than 90 days.

I think in this case a comment is merited, as upstream uses it for more than just setting the date&time of the build (which is the typical case).
