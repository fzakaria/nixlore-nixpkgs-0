From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: migrate to by-name
Date: Fri, 12 Dec 2025 07:14:16 +0000
Message-ID: <467970.c3645223826@nixpkgs.nixlore.dev>
In-Reply-To: <467970@nixpkgs.nixlore.dev>
References: <467970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467970#issuecomment-3645223826
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The history is lost here. I want others to be able to ask me questions about the commits on those files as well as trace the issue tracking, but the history on those files is now gone—instead these files were dropped, then added as new files vs. a move.
```
NAME
       git-mv - Move or rename a file, a directory, or a symlink

SYNOPSIS
       git mv [-v] [-f] [-n] [-k] <source> <destination>
```
This probably would have kept the history of these files as Git is kinda dumb about renames if the files change.

Or am I wrong about how this works? I don’t want all prior edits to be gone.
