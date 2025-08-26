From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-github-install: drop
Date: Tue, 26 Aug 2025 00:24:30 +0000
Message-ID: <436942.rc2299419069@nixpkgs.nixlore.dev>
In-Reply-To: <436942.patch.ddc03319fe55@nixpkgs.nixlore.dev>
References: <436942@nixpkgs.nixlore.dev> <436942.patch.ddc03319fe55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436942#discussion_r2299419069
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -799,7 +799,7 @@ mapAliases {
>    eintopf = lauti; # Project was renamed, added 2025-05-01
>    elasticsearch7Plugins = elasticsearchPlugins;
>    electronplayer = throw "'electronplayer' has been removed as it had been discontinued upstream since October 2024"; # Added 2024-12-17
> -
> +  elm-github-install = throw "'elm-github-install' has been removed as it is abandonned upstream and only support elm 0.18.0"; # Added 2025-08-25

```suggestion
  elm-github-install = throw "'elm-github-install' has been removed as it is abandoned upstream and only supports Elm 0.18.0"; # Added 2025-08-25
```
