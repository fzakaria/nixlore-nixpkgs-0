From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Wed, 14 Jan 2026 22:02:19 +0000
Message-ID: <435964.rc2692223014@nixpkgs.nixlore.dev>
In-Reply-To: <435964.rc2687994253@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev> <435964.rc2687994253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#discussion_r2692223014
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -144,6 +144,7 @@
>  
>  - `mpv-unwrapped.scripts` and `mpv-unwrapped.wrapper` have been removed. Please use `mpvScripts` and `mpv.override` accordingly.
>  
> +- `fetchFromSavannah` fetcher is now deprecated and using it will give a warning. It is expected to be fully removed in a future release if the snapshotting support is not restored.

Revised release notes to remove the last part and to also add a remark to using fetchgit or mirrors.
