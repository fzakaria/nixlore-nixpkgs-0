From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.clock-weather-card: 2.9.2 -> 2.9.3
Date: Wed, 24 Jun 2026 16:51:08 +0000
Message-ID: <528051.rc3468804539@nixpkgs.nixlore.dev>
In-Reply-To: <528051.rc3453277075@nixpkgs.nixlore.dev>
References: <528051@nixpkgs.nixlore.dev> <528051.rc3453277075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528051#discussion_r3468804539
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yarn-berry/fetcher/preserve-tar-owner-write-perms.patch b/pkgs/by-name/ya/yarn-berry/fetcher/preserve-tar-owner-write-perms.patch
> @@ -0,0 +1,18 @@
> [...]
> +
> +--- a/src/zip.rs
> ++++ b/src/zip.rs
> +@@ -137,6 +137,7 @@
> +                         },
> +                         Some(
> +                             mode as u16 & 0o755
> ++                                | 0o200

The current patch doesn't have even have author / date information, so it can't be applied.

I'd much prefer for you to open a MR over there, it'd be /way/ easier to react to review feedback etc.
