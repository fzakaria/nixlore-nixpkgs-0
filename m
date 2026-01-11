From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-style-search: init at version 1.1.0
Date: Sun, 11 Jan 2026 00:35:54 +0000
Message-ID: <478879.rc2679118318@nixpkgs.nixlore.dev>
In-Reply-To: <478879.r3647329457@nixpkgs.nixlore.dev>
References: <478879@nixpkgs.nixlore.dev> <478879.r3647329457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478879#discussion_r2679118318
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nix-style-search/default.nix b/pkgs/tools/misc/nix-style-search/default.nix
> @@ -0,0 +1,28 @@
> +{
> + stdenv,

The stdenv parameter is declared but not used in this package definition. Since buildGoModule is being used directly (which internally uses stdenv), this parameter can be removed from the function arguments.
```suggestion

```
