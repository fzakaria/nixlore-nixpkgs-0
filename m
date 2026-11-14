From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whois: drop
Date: Sat, 14 Nov 2026 07:49:10 +0000
Message-ID: <587996.rc4572351044@nixpkgs.nixlore.dev>
In-Reply-To: <587996.patch.c2ad6df3fa36@nixpkgs.nixlore.dev>
References: <587996@nixpkgs.nixlore.dev> <587996.patch.c2ad6df3fa36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587996#discussion_r4572351044
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -865,6 +865,7 @@ mapAliases {
>    WazeRouteCalculator = throw "'WazeRouteCalculator' has been renamed to/replaced by 'wazeroutecalculator'"; # Converted to throw 2025-10-29
>    websocket_client = throw "'websocket_client' has been renamed to/replaced by 'websocket-client'"; # Converted to throw 2025-10-29
>    wgnlpy = throw "'wgnlpy' has been removed, as the upstream repository was unmaintained for several years"; # Converted to throw 2025-11-24
> +  whois = throw "'whois' has been removed becuase it is no longer supported upstream. Consider use whoisdomain instead."; # Added 2026-11-14

```suggestion
  whois = throw "'whois' has been removed because it is no longer supported upstream. Consider using whoisdomain instead."; # Added 2026-11-14
```
