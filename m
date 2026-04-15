From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.24.0 -> 0.25.0
Date: Wed, 15 Apr 2026 22:13:34 +0000
Message-ID: <510431.rc3089681774@nixpkgs.nixlore.dev>
In-Reply-To: <510431.patch.8bc990806508@nixpkgs.nixlore.dev>
References: <510431@nixpkgs.nixlore.dev> <510431.patch.8bc990806508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510431#discussion_r3089681774
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -41,7 +41,7 @@ in
>            HBOX_DATABASE_DRIVER = "sqlite3";
>            HBOX_DATABASE_SQLITE_PATH = "/var/lib/homebox/data/homebox.db?_pragma=busy_timeout=999&_pragma=journal_mode=WAL&_fk=1";
>            HBOX_OPTIONS_ALLOW_REGISTRATION = "false";
> -          HBOX_OPTIONS_CHECK_GITHUB_RELEASE = "false";
> +          HBOX_OPTIONS_GITHUB_RELEASE_CHECK = "false";

this was causing non-failing errors in the `homebox.passthru.tests` when it was trying to check for release.
