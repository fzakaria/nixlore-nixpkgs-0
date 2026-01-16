From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioinflux: drop
Date: Fri, 16 Jan 2026 02:21:11 +0000
Message-ID: <480504.rc2696624074@nixpkgs.nixlore.dev>
In-Reply-To: <480504.patch.f05245675565@nixpkgs.nixlore.dev>
References: <480504@nixpkgs.nixlore.dev> <480504.patch.f05245675565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480504#discussion_r2696624074
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -58,6 +58,7 @@ mapAliases {
>  
>    # keep-sorted start case=no numeric=yes
>    abodepy = throw "'abodepy' has been renamed to/replaced by 'jaraco-abode'"; # Converted to throw 2025-10-29
> +  aioinflux = throw "'aioinflux' was removed because it is abandonned upstream"; # Added 2026-01-15

```suggestion
  aioinflux = throw "'aioinflux' was removed because it is abandonned upstream. For InfluxDB v2+ support, please use the official Python client library"; # Added 2026-01-15
```
