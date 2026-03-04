From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] crosswords: Unset `XDG_DATA_DIRS`
Date: Wed, 04 Mar 2026 21:18:54 +0000
Message-ID: <496187.rc2886168987@nixpkgs.nixlore.dev>
In-Reply-To: <496187.rc2878144135@nixpkgs.nixlore.dev>
References: <496187@nixpkgs.nixlore.dev> <496187.rc2878144135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496187#discussion_r2886168987
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crosswords/package.nix b/pkgs/by-name/cr/crosswords/package.nix

I tried applying your change and fixing the syntax, but the resulting binary seems to be broken:

```console
❯ ./result/bin/crosswords

(crosswords:37887): GLib-GIO-ERROR **: 22:17:11.170: Settings schema 'org.gnome.Crosswords' is not installed
Trace/breakpoint trap      (core dumped) ./result/bin/crosswords
```
