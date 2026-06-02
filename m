From: "rnovacek" <rnovacek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] silver-searcher: drop
Date: Tue, 02 Jun 2026 10:32:08 +0000
Message-ID: <525743.rc3340491721@nixpkgs.nixlore.dev>
In-Reply-To: <525743.patch.6d2532593145@nixpkgs.nixlore.dev>
References: <525743@nixpkgs.nixlore.dev> <525743.patch.6d2532593145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525743#discussion_r3340491721
X-GitHub-Login: rnovacek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1938,6 +1936,7 @@ mapAliases {
>    sierra-breeze-enhanced = throw "'sierra-breeze-enhanced' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
>    signal-desktop-bin = throw "'signal-desktop-bin' has been replaced by 'signal-desktop' which is built from source"; # Added 2026-03-02
>    signal-desktop-source = throw "'signal-desktop-source' has been renamed to/replaced by 'signal-desktop'"; # Converted to throw 2025-10-27
> +  silver-searcher = throw "'silver-surfer' has been removed as it has seen no development since 2020 and is stuck on the obsolete pcre library";

The error message says `'silver-surfer' has been removed` instead of `'silver-searcher' has been removed`. It's pretty confusing, took me a while to figure out what's wrong.
