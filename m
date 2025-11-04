From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joplin-cli: migrate from nodePackages
Date: Tue, 04 Nov 2025 15:46:34 +0000
Message-ID: <457963.rc2491044650@nixpkgs.nixlore.dev>
In-Reply-To: <457963.rc2491027596@nixpkgs.nixlore.dev>
References: <457963@nixpkgs.nixlore.dev> <457963.rc2491027596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457963#discussion_r2491044650
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -727,6 +727,7 @@ mapAliases {
>    jdk24_headless = throw "OpenJDK 24 was removed as it has reached its end of life"; # Added 2025-10-04
>    jikespg = throw "'jikespg' has been removed due to lack of maintenance upstream."; # Added 2025-06-10
>    jing = jing-trang; # Added 2025-09-18
> +  joplin = joplin-cli; # Added 2025-11-03

I figured calling it joplin-cli would be good since we also have `joplin-desktop` so we don't want users to think they're the same or anything(yes the description says CLI, but still.)
