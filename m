From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.13.0 -> 3.0.1
Date: Sat, 21 Nov 2026 18:30:15 +0000
Message-ID: <590890.rc4654303471@nixpkgs.nixlore.dev>
In-Reply-To: <590890.r6007271585@nixpkgs.nixlore.dev>
References: <590890@nixpkgs.nixlore.dev> <590890.r6007271585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590890#discussion_r4654303471
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
> @@ -9,7 +9,15 @@
> [...]
> +- `aurral` 3.0.1 removes Last.fm support, Lidarr mode, and the `AUTH_USER`/`AUTH_PASSWORD` environment variables.
> +  Complete database migrations on Aurral 2.x before upgrading.
> +  Back up the data directory before upgrading.
> +  To downgrade, restore the pre-upgrade database.
> +  Manage users in the application.
> +  Use the Lidarr plugin for Lidarr integration.
> +  Rename `DOWNLOAD_FOLDER` to `LIBRARY_FOLDER`.
> +  Aurral still supports the deprecated name.

If it does, then why do we need to mention it at all?
