From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] far2l: Enable plugins
Date: Sun, 28 Jun 2026 23:21:00 +0000
Message-ID: <536419.rc3488697800@nixpkgs.nixlore.dev>
In-Reply-To: <536419.patch.ba75a043c26d@nixpkgs.nixlore.dev>
References: <536419@nixpkgs.nixlore.dev> <536419.patch.ba75a043c26d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536419#discussion_r3488697800
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
> @@ -16,28 +15,63 @@
> [...]
> +  withIncsrch ? true, # Incremental search plugin
> +  withInside ? true, # Inside plugin
> +  withSimpleindent ? true, # Simple indent plugin
> +  withTmppanel ? true, # Temporary panel plugin
> +  withHexitor ? true, # Hex editor plugin
> +  withOpenwith ? true, # Open with plugin
> +  withEdsort ? true, # Editor sort plugin
> +  withMemo ? true, # Memo plugin

I can't help but wonder if these should be disabled by default since they were not included before? And then a new meta package should be created like `far2lFull` similar to how nixpkgs-review does? https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ni/nixpkgs-reviewFull/package.nix
