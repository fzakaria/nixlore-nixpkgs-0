From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Fri, 14 Aug 2026 03:02:48 +0000
Message-ID: <552103.rc3780700623@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.36a6c18639cf@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.36a6c18639cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r3780700623
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/provision-check-sort.lua b/nixos/modules/services/mail/stalwart/provision-check-sort.lua
> @@ -0,0 +1,349 @@
> [...]
> +	- report any type errors
> +	- report any ID references without a corresponding definition
> +- if checking was successful, do a topological sort of the entries, ensuring definitions come before references
> +- write to the output file (path in arg #3)
> +--]]--
> +
> +-- startup
> +local input, output_path, schema_path = ...

> open the `stalwart-cli apply` .ndjson input (arg #1) and stalwart json schema (path in arg #2)

This comment contradicts the parameter orderings on this line
