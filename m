From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Sat, 12 Sep 2026 00:10:29 +0000
Message-ID: <557896.rc3994341688@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.be9fc8210149@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.be9fc8210149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3994341688
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/swift.section.md b/doc/languages-frameworks/swift.section.md
> @@ -11,47 +11,86 @@ nix-shell -p swift --run 'swiftc -' <<< 'print("Hello world!")'
> [...]
> +The first time you build your  package, you will need to set `hash` to an empty value by using `lib.fakeHash` to get the hash for your dependencies.
> +The following optional attributes can also be used:
> +
> +- `name`: Sets the name of the vendored dependencies fixed-output derivation.
> +  You can also use `pname` and `version` to set the `name`.
> +  This is often easier because you can inherit them from `finalAttrs`.
> +- `sourceRoot`: Sets the path where `Package.swift` and `Package.resolved` can be found if they are not in their default, top-level location.
> +- `patches`: Can be used to apply patches to your project before the depencies are vendored.

nit: depen*den*cies
