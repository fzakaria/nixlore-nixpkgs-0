From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webfontkitgenerator: 1.2.0 -> 1.3.0
Date: Sun, 27 Jul 2025 17:22:15 +0000
Message-ID: <428595.rc2234067077@nixpkgs.nixlore.dev>
In-Reply-To: <428595.patch.6734b696a580@nixpkgs.nixlore.dev>
References: <428595@nixpkgs.nixlore.dev> <428595.patch.6734b696a580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428595#discussion_r2234067077
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2139,6 +2139,7 @@ mapAliases {
>    ''; # Add 2023-07-29
>    waypoint = throw "waypoint has been removed from nixpkgs as the upstream project was archived"; # Added 2024-04-24
>    wcurl = throw "'wcurl' has been removed due to being bundled with 'curl'"; # Added 2025-07-04
> +  webfontkitgenerator = webfont-bundler;

```suggestion
  webfontkitgenerator = webfont-bundler; # Added 2025-07-27
```
