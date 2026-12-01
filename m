From: "nicopap" <nicopap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] broot: remove stale RUSTONIG_SYSTEM_LIBONIG
Date: Tue, 01 Dec 2026 08:21:30 +0000
Message-ID: <560941.c7305211954@nixpkgs.nixlore.dev>
In-Reply-To: <560941@nixpkgs.nixlore.dev>
References: <560941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560941#issuecomment-7305211954
X-GitHub-Login: nicopap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A followup PR could also remove the `libgit2` dependency. [Broot doesn't use `git2` since `1.60.0`](https://github.com/Canop/broot/releases/tag/v1.60.0).
