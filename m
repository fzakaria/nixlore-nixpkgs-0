From: "SeTSeR" <SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] far2l: update dependencies
Date: Wed, 26 Aug 2026 18:59:42 +0000
Message-ID: <543477.rc3865845922@nixpkgs.nixlore.dev>
In-Reply-To: <543477.rc3610991473@nixpkgs.nixlore.dev>
References: <543477@nixpkgs.nixlore.dev> <543477.rc3610991473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543477#discussion_r3865845922
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
> @@ -16,28 +15,69 @@
> [...]
> +  withIncsrch ? true, # Incremental search plugin
> +  withInside ? true, # Inside plugin
> +  withSimpleindent ? true, # Simple indent plugin
> +  withTmppanel ? true, # Temporary panel plugin
> +  withHexitor ? true, # Hex editor plugin
> +  withOpenwith ? true, # Open with plugin
> +  withEdsort ? true, # Editor sort plugin
> +  withMemo ? true, # Memo plugin

I reduced scope of this PR, now it contains only update and dependencies removal. Plugins overhaul would be made in some later PRs, so we can at least unblock updates to a latest master. @SuperSandro2000, may we merge this version as is then?
