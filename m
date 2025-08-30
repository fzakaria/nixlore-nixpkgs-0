From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memos: init module
Date: Sat, 30 Aug 2025 17:29:22 +0000
Message-ID: <426687.rc2312032846@nixpkgs.nixlore.dev>
In-Reply-To: <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
References: <426687@nixpkgs.nixlore.dev> <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426687#discussion_r2312032846
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -0,0 +1,197 @@
> [...]
> +      type = envFileFormat.type;
> +      description = ''
> +        The environment variables to configure Memos.
> +
> +        ::: {.note}
> +        At time of writing, there is no clear documentation about possible values.
> +        It's possible to convert CLI flags into these variables.
> +        Example : CLI flag "unix-sock" converts to {env}`MEMOS_UNIX_SOCK`.

Nit: is it clearer to use the actuaul `--` option-flag syntax here?

```suggestion
        Example: CLI flag `--unix-sock` converts to {env}`MEMOS_UNIX_SOCK`.
```
