From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero: Use release channel
Date: Wed, 10 Jun 2026 12:31:22 +0000
Message-ID: <519431.rc3388279059@nixpkgs.nixlore.dev>
In-Reply-To: <519431.patch.e12e83406075@nixpkgs.nixlore.dev>
References: <519431@nixpkgs.nixlore.dev> <519431.patch.e12e83406075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519431#discussion_r3388279059
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero/avoid-git.patch b/pkgs/by-name/zo/zotero/avoid-git.patch
> @@ -1,16 +1,3 @@
> [...]
> --hash=$(git -C "$ROOT_DIR" rev-parse --short HEAD)
> -+hash="0000000000000000000000000000000000000000"
> - 
> - build_dir=$(mktemp -d)
> - cleanup() { rm -rf "$build_dir"; }
>  diff --git a/js-build/note-editor.js b/js-build/note-editor.js
>  index 1435730342..6eebb10c50 100644
>  --- a/js-build/note-editor.js

This patch file is named `avoid-git.patch`, but the remaining content shown is a modification to `js-build/note-editor.js` and the prior `dir_build`/git-related hunk was removed. Renaming the patch to reflect its current purpose (and updating its reference(s) in `package.nix`) would reduce confusion and make future maintenance easier.
