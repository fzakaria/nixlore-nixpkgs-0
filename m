From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luarenamer: init at 5.10.1; shoko: add plugin test
Date: Thu, 15 Jan 2026 09:28:21 +0000
Message-ID: <480095.rc2693623748@nixpkgs.nixlore.dev>
In-Reply-To: <480095.rc2692282924@nixpkgs.nixlore.dev>
References: <480095@nixpkgs.nixlore.dev> <480095.rc2692282924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480095#discussion_r2693623748
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luarenamer/package.nix b/pkgs/by-name/lu/luarenamer/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "Mik1ll";
> +    repo = "LuaRenamer";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-ZN7o9q3APgc7vL+IRpk6Phd0Btpzyqdp53aoGp6sA8o=";
> +  };
> +
> +  patches = [
> +    ./nozip.patch

Unfortunately there is no way to disable `csproj` targets using command line flags. It seems rather common for patches to remove them entirely here in nixpkgs
