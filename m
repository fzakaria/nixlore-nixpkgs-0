From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.13.0 -> 3.0.1
Date: Sat, 21 Nov 2026 18:41:38 +0000
Message-ID: <590890.rc4654343665@nixpkgs.nixlore.dev>
In-Reply-To: <590890.r6007271585@nixpkgs.nixlore.dev>
References: <590890@nixpkgs.nixlore.dev> <590890.r6007271585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590890#discussion_r4654343665
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
> @@ -9,7 +9,15 @@
> 
> -- Create the first release note entry in this section!
> +- `aurral` 3.0.1 removes Last.fm support, Lidarr mode, and the `AUTH_USER`/`AUTH_PASSWORD` environment variables.
> +  Complete database migrations on Aurral 2.x before upgrading.
> +  Back up the data directory before upgrading.
> +  To downgrade, restore the pre-upgrade database.
> +  Manage users in the application.

Let's be a bit more explicit about the impact: say smth to the effect of: _if you currently use `AUTH_PASSWORD`, create admin user in UI before upgrade_.
