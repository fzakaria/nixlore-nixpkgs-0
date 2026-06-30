From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libmemcached: 1.0.18 -> 1.1.4
Date: Tue, 30 Jun 2026 05:32:56 +0000
Message-ID: <529215.c4840217168@nixpkgs.nixlore.dev>
In-Reply-To: <529215@nixpkgs.nixlore.dev>
References: <529215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529215#issuecomment-4840217168
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke build on aarch64-darwin.  I re-tested that reverting this PR atop `staging-next` would fix it.  Report says that over 3k jobs get blocked by this (and we're lucky that we just ditched x86_64-darwin).

/cc staging-next PR: #535855
