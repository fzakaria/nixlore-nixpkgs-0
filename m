From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-style-search: init at version 1.1.0
Date: Sun, 11 Jan 2026 00:35:53 +0000
Message-ID: <478879.rc2679118315@nixpkgs.nixlore.dev>
In-Reply-To: <478879.r3647329457@nixpkgs.nixlore.dev>
References: <478879@nixpkgs.nixlore.dev> <478879.r3647329457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478879#discussion_r2679118315
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nix-style-search/default.nix b/pkgs/tools/misc/nix-style-search/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  vendorHash = "sha256-NICwZgVyJ9q9Eg0b7vU0QJSkyAaK+BW0fPFGZXtDkbk=";
> +
> +  subPackages = [ "cmd/nix-style-search" ];
> +
> +  meta = with lib; {
> +    description = "A stylish (community-driven) search tool for Nix packages";
> +    license = licenses.asl20;
> +    maintainers = [ "snowflake-hd" ];

The maintainers field should use a reference from lib.maintainers instead of a plain string. If "snowflake-hd" is not yet in the maintainers list, you should either add yourself to maintainers/maintainer-list.nix first, or use an empty list if you prefer not to be a maintainer.
```suggestion
    maintainers = [ ];
```
