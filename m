From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luarocks-packages.csv: fix unsupported comment + bumped luarocks-nix
Date: Tue, 31 Mar 2026 17:26:45 +0000
Message-ID: <505122.rc3017284351@nixpkgs.nixlore.dev>
In-Reply-To: <505122.patch.3c2cf57a781d@nixpkgs.nixlore.dev>
References: <505122@nixpkgs.nixlore.dev> <505122.patch.3c2cf57a781d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505122#discussion_r3017284351
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -5090,8 +5632,16 @@ final: prev: {
> [...]
> +        longDescription = ''
> +          This module can inject deterministic versions of core Lua
> +                functions that do not behave identically across all supported Lua
> +                implementations into your module's lexical environment.   Each
> +                function is as thin and fast a version as is possible in each Lua
> +                implementation, evaluating to the Lua C implementation with no
> +                overhead when semantics allow.
> +        '';

Weird some of them are super indented like that.
