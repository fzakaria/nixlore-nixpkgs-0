From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc: clear stale opaque markers from mutable overlay upperdir
Date: Tue, 05 May 2026 22:43:30 +0000
Message-ID: <507963.c4383697509@nixpkgs.nixlore.dev>
In-Reply-To: <507963@nixpkgs.nixlore.dev>
References: <507963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507963#issuecomment-4383697509
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice & readable, thank you! LGTM, but I think we should wait until after 26.05 branch off with this?

It would actually be nice to have this included in the release because it fixes a bug in the current implementation that's pretty hard to diagnose without diving deep into how overlayfs works.
