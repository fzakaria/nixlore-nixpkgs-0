From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luarenamer: init at 5.10.1; shoko: add plugin test
Date: Wed, 14 Jan 2026 17:40:08 +0000
Message-ID: <480095.rc2691416103@nixpkgs.nixlore.dev>
In-Reply-To: <480095.patch.3495148bb03b@nixpkgs.nixlore.dev>
References: <480095@nixpkgs.nixlore.dev> <480095.patch.3495148bb03b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480095#discussion_r2691416103
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luarenamer/package.nix b/pkgs/by-name/lu/luarenamer/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/Mik1ll/LuaRenamer";
> +    changelog = "https://github.com/Mik1ll/LuaRenamer/releases/tag/${finalAttrs.version}";
> +    description = "Plugin for Shoko Server that allows users to rename their collection via an Lua 5.4 interface.";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      diniamo

Please don't add me here, and same for the withPlugins test.
