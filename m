From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memos: init module
Date: Sat, 30 Aug 2025 17:04:07 +0000
Message-ID: <426687.rc2312025285@nixpkgs.nixlore.dev>
In-Reply-To: <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
References: <426687@nixpkgs.nixlore.dev> <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426687#discussion_r2312025285
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -0,0 +1,197 @@
> [...]
> +
> +    user = lib.mkOption {
> +      type = lib.types.str;
> +      description = ''
> +        The user to run Memos as.
> +
> +        ::: {.note}
> +        If changing the default value, **You** are responsible of creating the corresponding user with {option}`users.users`.

Nit: "You" should not be capititalised, it's not a proper noun, nor the start of a new sentence:

```suggestion
        If changing the default value, **you** are responsible of creating the corresponding user with {option}`users.users`.
```
