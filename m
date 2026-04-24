From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean4: remove cadical copy
Date: Fri, 24 Apr 2026 14:24:14 +0000
Message-ID: <513024.r4171201864@nixpkgs.nixlore.dev>
In-Reply-To: <513024@nixpkgs.nixlore.dev>
References: <513024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513024#pullrequestreview-4171201864
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Adopting this in https://github.com/NixOS/nixpkgs/pull/511524/changes/ef9e58f45a383642f469dba0c69fa6a376b5bb74 for `leanPackages.lean4`, where cadical is added to the symlinkJoin paths since Lean resolves it via `IO.appDir` sibling lookup.

Reviewed-by: nadja-y <nadja-y@users.noreply.github.com>
