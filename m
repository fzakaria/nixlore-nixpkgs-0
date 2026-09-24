From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Thu, 24 Sep 2026 19:10:02 +0000
Message-ID: <563175.rc4097436685@nixpkgs.nixlore.dev>
In-Reply-To: <563175.patch.db190c809445@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.patch.db190c809445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4097436685
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -243,6 +243,8 @@
>    To prevent loading the `early-default` library,
>    set `inhibit-early-default-init` in `early-init.el`.
>  
> +- Emacs wrapper now include fonts provided by `emacs.pkgs.withPackages`.

```suggestion
- Emacs now can use fonts added via `emacs.pkgs.withPackages`.
```

A bit more user-oriented.
