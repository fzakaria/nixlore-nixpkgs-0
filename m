From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple64-netplay-server: 2025.03.1 -> 1.0.39, renamed to gopher64-netplay-server
Date: Sat, 01 Aug 2026 19:33:40 +0000
Message-ID: <548174.rc3696455218@nixpkgs.nixlore.dev>
In-Reply-To: <548174.patch.d88f1e8dd05f@nixpkgs.nixlore.dev>
References: <548174@nixpkgs.nixlore.dev> <548174.patch.d88f1e8dd05f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548174#discussion_r3696455218
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2168,6 +2170,7 @@ mapAliases {
>    signal-desktop-bin = throw "'signal-desktop-bin' has been replaced by 'signal-desktop' which is built from source"; # Added 2026-03-02
>    signal-desktop-source = throw "'signal-desktop-source' has been renamed to/replaced by 'signal-desktop'"; # Converted to throw 2025-10-27
>    silver-searcher = throw "'silver-searcher' has been removed as it has seen no development since 2020 and is stuck on the obsolete pcre library. Consider using 'silver-searcher-ng', which is a fork with support for PCRE2.";
> +  simple64-netplay-server = throw "'simple64-netplay-server' has been renamed to 'gopher64-netplay-server'"; # Added 2026-08-01

This should be an alias
```suggestion
  simple64-netplay-server = gopher64-netplay-server; # Added 2026-08-01
```
