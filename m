From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages: Add command to audit packages
Date: Thu, 18 Sep 2025 11:42:37 +0000
Message-ID: <443737.rc2358781712@nixpkgs.nixlore.dev>
In-Reply-To: <443737.patch.82c23622c723@nixpkgs.nixlore.dev>
References: <443737@nixpkgs.nixlore.dev> <443737.patch.82c23622c723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443737#discussion_r2358781712
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/audit-ruby-packages/default.nix b/maintainers/scripts/audit-ruby-packages/default.nix
> @@ -0,0 +1,15 @@
> +let
> +pkgs = import <nixpkgs> { };

`<nixpkgs>` will not audit currently checkout git tree

import ../../..
