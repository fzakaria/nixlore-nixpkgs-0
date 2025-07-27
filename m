From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: 140.0.4-1 -> 141.0-1
Date: Sun, 27 Jul 2025 22:51:01 +0000
Message-ID: <428934.rc2234161423@nixpkgs.nixlore.dev>
In-Reply-To: <428934.patch.756654e630dd@nixpkgs.nixlore.dev>
References: <428934@nixpkgs.nixlore.dev> <428934.patch.756654e630dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428934#discussion_r2234161423
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/librewolf/src.json b/pkgs/applications/networking/browsers/librewolf/src.json
> @@ -1,11 +1,11 @@
> [...]
> +    "rev": "141.0-1",
> +    "hash": "sha256-sgs/96soNX6kHWzXSZW0Hkh5lBoMffRMhlOa3BJoY6I="
>    },
>    "firefox": {
> -    "version": "140.0.4",
> -    "hash": "sha512-PefAhxuKRWg/XCJvs+keWX6Pie8VSyCLKlfE0+qfOctcaey9Xso7baaNN3VojSKJwTYMfREMZ7sb4c8m74zzbQ=="
> +    "version": "141.0",
> +    "hash": "sha256-gJgqhLt8pBpnrAczId6W904MJfKW0ZykMrEfwqM1Ncg="

Can you generate the sha512 hash instead of replacing it with sha256 here?

If you have the URL of the file, you can generate it with `nix-prefetch-url --type sha512 https://foo/bar/baz`
