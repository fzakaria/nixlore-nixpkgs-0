From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] jetbrains.*: expose libdbm, general cleanups
Date: Sun, 16 Aug 2026 17:10:22 +0000
Message-ID: <553326.rc3792304032@nixpkgs.nixlore.dev>
In-Reply-To: <553326.patch.c9211d1b1fb6@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev> <553326.patch.c9211d1b1fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326#discussion_r3792304032
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/linux.nix b/pkgs/applications/editors/jetbrains/builder/linux.nix
> @@ -1,47 +1,45 @@
> [...]
> -  udev,
> -  e2fsprogs,
> -  python3,
> -  autoPatchelfHook,
> -  glibcLocales,
> -  fontconfig,
> -  libGL,
> -  libx11,

Thanks for making "sorting" a separate commit; it makes git history much easier to follow.

Optionally, if you're wanting to enforce this long-term you could add [keep-sorted](https://github.com/google/keep-sorted) directives, which our treefmt config will enforce.
