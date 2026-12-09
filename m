From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jinja2-cli: add jonasfranke to maintainers
Date: Wed, 09 Dec 2026 23:25:07 +0000
Message-ID: <599798.rc4865211271@nixpkgs.nixlore.dev>
In-Reply-To: <599798.patch.9bb0f098cd19@nixpkgs.nixlore.dev>
References: <599798@nixpkgs.nixlore.dev> <599798.patch.9bb0f098cd19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599798#discussion_r4865211271
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209232507.__V6frJ9ri9RhjzAuwMmFBK7OEAS5h4YgGBn6gAW5Is@z>

> diff --git a/pkgs/by-name/ji/jinja2-cli/package.nix b/pkgs/by-name/ji/jinja2-cli/package.nix
> @@ -2,6 +2,7 @@
>    lib,
>    python3,

It's preferred to use python3Packages instead of python3.pkgs due to how it handles cross-compilation.

```suggestion
  python3Packages,
```
