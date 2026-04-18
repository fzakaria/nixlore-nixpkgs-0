From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] types.attrList: init
Date: Sat, 18 Apr 2026 17:16:57 +0000
Message-ID: <510698.rc3105535788@nixpkgs.nixlore.dev>
In-Reply-To: <510698.patch.f1b62fdc4ebb@nixpkgs.nixlore.dev>
References: <510698@nixpkgs.nixlore.dev> <510698.patch.f1b62fdc4ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510698#discussion_r3105535788
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -494,6 +494,23 @@ Composed types are types that take a type as parameter. `listOf
> 
>        Displays the option as `foo.<id>` in the manual.
> 
> +`types.attrList` *`t`*
> +
> +:   An ordered list of single-attribute attribute sets, where each value is of *`t`* type.
> +    The output is always `[ { name1 = value1; } { name2 = value2; } ... ]`.

would be nicer if the output would be more attrset shaped. finding the value of a specific attr would probably be a common operation and it seems a bit annoying to do on a list which we have to filter every time?
