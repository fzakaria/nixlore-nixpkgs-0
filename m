From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] session-desktop: build from source
Date: Fri, 26 Sep 2025 17:58:56 +0000
Message-ID: <445474.rc2383109459@nixpkgs.nixlore.dev>
In-Reply-To: <445474.rc2383071248@nixpkgs.nixlore.dev>
References: <445474@nixpkgs.nixlore.dev> <445474.rc2383071248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445474#discussion_r2383109459
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/session-desktop/package.nix b/pkgs/by-name/se/session-desktop/package.nix
> @@ -1,67 +1,412 @@
> [...]
> +  cctools,
> +  darwin,
>  }:
>  
>  let
> -  version = "1.15.2";
> -  pname = "session-desktop";
> +  fake-git = writeShellScriptBin "git" ''

You mean `fake-git = writeShellScriptBin "git" (lib.readFile ./fake-git.sh);`?
