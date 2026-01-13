From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Tue, 13 Jan 2026 20:17:06 +0000
Message-ID: <435964.rc2687994253@nixpkgs.nixlore.dev>
In-Reply-To: <435964.patch.03b2128fcc98@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev> <435964.patch.03b2128fcc98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#discussion_r2687994253
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -144,6 +144,7 @@
>  
>  - `mpv-unwrapped.scripts` and `mpv-unwrapped.wrapper` have been removed. Please use `mpvScripts` and `mpv.override` accordingly.
>  
> +- `fetchFromSavannah` fetcher is now deprecated and using it will give a warning. It is expected to be fully removed in a future release if the snapshotting support is not restored.

```suggestion
- `fetchFromSavannah` fetcher is now deprecated and using it will give a warning. It is expected to be fully removed in a future release.
```

From your [link][1], it is clear that cgit snapshots will not be restored.

> I'll tell the others to turn off the cgit snapshots

[1]: https://lists.gnu.org/archive/html/savannah-hackers/2025-12/msg00017.html
