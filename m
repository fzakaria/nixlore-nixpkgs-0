From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: convfont: wrong license
Date: Mon, 02 Feb 2026 16:42:49 +0000
Message-ID: <486295.c3836399747@nixpkgs.nixlore.dev>
In-Reply-To: <486295@nixpkgs.nixlore.dev>
References: <486295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486295#issuecomment-3836399747
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/359462 for context. Now that a license has been added to the repo, I'd say it's fine to set `meta.license` back to WTFPL. Feel free to open a PR for this.

Also, if you rely on this package, consider [adopting it](https://github.com/NixOS/nixpkgs/tree/2a43f08cf3d5963e4036bd300861e76c43973dd8/maintainers#how-to-become-a-maintainer) by adding yourself as a maintainer.
