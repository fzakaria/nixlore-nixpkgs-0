From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luarocks-packages.csv: fix unsupported comment + bumped luarocks-nix
Date: Tue, 31 Mar 2026 20:22:32 +0000
Message-ID: <505122.rc3018182919@nixpkgs.nixlore.dev>
In-Reply-To: <505122.rc3015778021@nixpkgs.nixlore.dev>
References: <505122@nixpkgs.nixlore.dev> <505122.rc3015778021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505122#discussion_r3018182919
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -1827,8 +2009,9 @@ final: prev: {
>  
>        meta = {
>          homepage = "https://github.com/Lua-cURL";
> -        description = "Lua binding to libcurl";
>          license.fullName = "MIT/X11";
> +        description = "Lua binding to libcurl";
> +        longDescription = "";

This is empty `longDescription`, not ordering issue.
