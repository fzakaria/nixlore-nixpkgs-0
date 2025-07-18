From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: shorten inline comments
Date: Fri, 18 Jul 2025 14:39:09 +0000
Message-ID: <426309.rc2216217558@nixpkgs.nixlore.dev>
In-Reply-To: <426309.rc2215268201@nixpkgs.nixlore.dev>
References: <426309@nixpkgs.nixlore.dev> <426309.rc2215268201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426309#discussion_r2216217558
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -1,21 +1,18 @@
> [...]
> 
>  - Built on platform:
>    - [ ] x86_64-linux
>    - [ ] aarch64-linux
>    - [ ] x86_64-darwin
>    - [ ] aarch64-darwin
> -- Tested, as applicable:
> +- Tested:

In the bigger picture of the whole list an explicit `, as applicable` *only* on this item, can be interpreted as: All other items always apply.

Aka, you read this:
```
<!-- Please check what applies. -->

- [ ] A
- [ ] B
- [ ] C, if applicable
- [ ] D
- [ ] E
```
This is very misleading, imho. It can create the false impression that A, B, D and E *must* be checked and *only* C sometimes applies and sometimes doesn't.
