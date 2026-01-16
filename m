From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelane: init at 3.0.0.dev47-unstable-2026-01-16
Date: Fri, 16 Jan 2026 10:54:50 +0000
Message-ID: <471712.c3759452841@nixpkgs.nixlore.dev>
In-Reply-To: <471712@nixpkgs.nixlore.dev>
References: <471712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471712#issuecomment-3759452841
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe you already answered this, but wouldn't it work to fetch the `3.0.0.dev47` tag instead of this commit?

I would have to apply a second PR since that release:
https://github.com/librelane/librelane/pull/843
Whatever you prefer.

I expect the newer PR 844 to be merged before a dev48, after which I would immediately update librelane in Nix, dropping the patch(es).

It can be done before or after merging, I'm just committed to get it merged. :)
