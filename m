From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.prefect: 3.5.0 -> 3.7.0
Date: Wed, 29 Apr 2026 18:36:19 +0000
Message-ID: <514306.rc3163327264@nixpkgs.nixlore.dev>
In-Reply-To: <514306.rc3162403274@nixpkgs.nixlore.dev>
References: <514306@nixpkgs.nixlore.dev> <514306.rc3162403274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514306#discussion_r3163327264
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fakeredis/lupa.patch b/pkgs/development/python-modules/fakeredis/lupa.patch
> @@ -0,0 +1,11 @@
> +--- a/fakeredis/commands_mixins/scripting_mixin.py
> ++++ b/fakeredis/commands_mixins/scripting_mixin.py
> +@@ -22,7 +22,7 @@
> + from .._typing import VersionType, ServerType
> + 
> + __LUA_RUNTIMES_MAP = {
> +-    "5.1": "lupa.lua51",

Won't this break when the Lua version in Nixpkgs is updated?
