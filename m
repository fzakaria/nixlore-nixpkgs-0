From: "tempergate" <tempergate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] far2l: Enable plugins
Date: Mon, 29 Jun 2026 00:06:01 +0000
Message-ID: <536419.rc3488757662@nixpkgs.nixlore.dev>
In-Reply-To: <536419.rc3488697800@nixpkgs.nixlore.dev>
References: <536419@nixpkgs.nixlore.dev> <536419.rc3488697800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536419#discussion_r3488757662
X-GitHub-Login: tempergate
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

> I can't help but wonder if these should be disabled by default

they were included, but previous version just wasn't allowed to make that configurations. 
far2l plugins are all enabled by default, if there are no parameter options in cmake
