From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeditor: 1.4.1 -> 1.4.5; add update script
Date: Wed, 27 Aug 2025 03:58:08 +0000
Message-ID: <437372.rc2302774979@nixpkgs.nixlore.dev>
In-Reply-To: <437372.r3158187719@nixpkgs.nixlore.dev>
References: <437372@nixpkgs.nixlore.dev> <437372.r3158187719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437372#discussion_r2302774979
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apkeditor/update.rb b/pkgs/by-name/ap/apkeditor/update.rb
> @@ -0,0 +1,92 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i ruby -p nix-prefetch-git

```suggestion
#!nix-shell -i ruby -p nix-prefetch-git ruby
```
you still need the Ruby package to provide a `ruby` executable to you
