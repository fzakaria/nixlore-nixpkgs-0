From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.attrsets.genAttrs': init
Date: Sun, 31 Aug 2025 07:54:21 +0000
Message-ID: <436434.rc2312316574@nixpkgs.nixlore.dev>
In-Reply-To: <436434.patch.301abe827ba5@nixpkgs.nixlore.dev>
References: <436434@nixpkgs.nixlore.dev> <436434.patch.301abe827ba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436434#discussion_r2312316574
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -1216,7 +1216,40 @@ rec {
> [...]
> +
> +    `xs`
> +
> +    : A list of strings used as generator.
> +
> +    `f`
> +
> +    : A function, given the a string s from the list xs, returns a new `nameValuePair`.

```suggestion
    : A function, given a string `s` from the list `xs`, returns a new `nameValuePair`.
```
