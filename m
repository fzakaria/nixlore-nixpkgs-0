From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luvus: init at 0.11.0
Date: Thu, 13 Aug 2026 18:14:35 +0000
Message-ID: <546545.rc3777965390@nixpkgs.nixlore.dev>
In-Reply-To: <546545@nixpkgs.nixlore.dev>
References: <546545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546545#discussion_r3777965390
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bohay/package.nix b/pkgs/by-name/bo/bohay/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  #
> +  #   suffix - the user's own copy wins if they have one. `gh` ships often and is
> +  #            usually already authenticated, and people pin `git` and `ssh`.
> +  #   prefix - bohay only needs *a* working one, so overriding gains nothing.
> +  #
> +  # No `ps` here: Linux reads `/proc` directly and only falls back to `ps` when
> +  # `/proc` is not mounted, in which case `ps` cannot work either; macOS uses the
> +  # system `ps`. So `procps` would be dead weight.

```suggestion
```
This is kind of an elaborate distraction for a simple note.  The code itself is pretty readable here.
