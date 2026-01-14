From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luarenamer: init at 5.10.1; shoko: add plugin test
Date: Wed, 14 Jan 2026 22:21:04 +0000
Message-ID: <480095.rc2692270110@nixpkgs.nixlore.dev>
In-Reply-To: <480095.patch.3495148bb03b@nixpkgs.nixlore.dev>
References: <480095@nixpkgs.nixlore.dev> <480095.patch.3495148bb03b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480095#discussion_r2692270110
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luarenamer/package.nix b/pkgs/by-name/lu/luarenamer/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/Mik1ll/LuaRenamer";
> +    changelog = "https://github.com/Mik1ll/LuaRenamer/releases/tag/${finalAttrs.version}";
> +    description = "Plugin for Shoko Server that allows users to rename their collection via an Lua 5.4 interface.";
> +    license = lib.licenses.mit;

From a quick glance at upstream they have GPL and LGPL 3.0.
