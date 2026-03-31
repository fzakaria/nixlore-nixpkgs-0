From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luarocks-packages.csv: fix unsupported comment + bumped luarocks-nix
Date: Tue, 31 Mar 2026 17:26:24 +0000
Message-ID: <505122.rc3017282435@nixpkgs.nixlore.dev>
In-Reply-To: <505122.patch.3c2cf57a781d@nixpkgs.nixlore.dev>
References: <505122@nixpkgs.nixlore.dev> <505122.patch.3c2cf57a781d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505122#discussion_r3017282435
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -5563,9 +6132,13 @@ final: prev: {
> [...]
> -        description = "An XML Parser written entirely in Lua that works for Lua 5.1+";
>          maintainers = with lib.maintainers; [ teto ];
>          license.fullName = "MIT";
> +        description = "An XML Parser written entirely in Lua that works for Lua 5.1+";
> +        longDescription = ''
> +          Enables parsing a XML string into a Lua Table and
> +             converting a Lua Table to an XML string.
> +        '';

Another weird formatting.
