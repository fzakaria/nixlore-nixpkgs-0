From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openconnect: add update script
Date: Fri, 16 Jan 2026 00:23:19 +0000
Message-ID: <480375.rc2696429352@nixpkgs.nixlore.dev>
In-Reply-To: <480375.rc2694629067@nixpkgs.nixlore.dev>
References: <480375@nixpkgs.nixlore.dev> <480375.rc2694629067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480375#discussion_r2696429352
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect/common.nix b/pkgs/tools/networking/openconnect/common.nix
> @@ -1,8 +1,4 @@
> -{
> -  version,
> -  src,
> -}:
> -
> +_:

But `common.nix` is still kept around, get rid of it. Then have a look at your commits: you are changing `common.nix` *after* the merge to `default.nix`
