From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memos: init module
Date: Fri, 29 Aug 2025 20:04:51 +0000
Message-ID: <426687.rc2311075660@nixpkgs.nixlore.dev>
In-Reply-To: <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
References: <426687@nixpkgs.nixlore.dev> <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426687#discussion_r2311075660
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -0,0 +1,175 @@
> [...]
> +      '';
> +    };
> +    dsn = mkOption {
> +      default = null;
> +      type = types.nullOr types.str;
> +      description = ''
> +        Specifies the database source name (DSN) for connecting to the database.
> +        Note that each database driver has its own format for specifying the DSN.

> [!NOTE]
> We can use [admonitions](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#admonitions) if you want this to render as an "actual" note

```
::: {.note}

The note text here

:::
```

---

Also: [one-sentence-per](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line) line is great (well done)! If you want to show line breaks or paragraph breaks in the rendered docs, this is not enough, though. If you want a paragraph break, for example, you need a blank line (as per standard markdown).
