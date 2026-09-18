From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] static-server: add novalkun to maintainers
Date: Fri, 18 Sep 2026 09:31:27 +0000
Message-ID: <564497.r5246328680@nixpkgs.nixlore.dev>
In-Reply-To: <564497@nixpkgs.nixlore.dev>
References: <564497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564497#pullrequestreview-5246328680
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Backport of #563587 to `release-26.05`.

Verified:
- Single-line metadata change: `maintainers = [ ]` → `[ lib.maintainers.novalkun ]`; file under `pkgs/by-name/*`.
- Clean cherry-pick with a proper `cherry picked from` marker; result identical to `master`.
- `novalkun` is present in `release-26.05`'s `maintainer-list.nix` (added via #564417), so this evaluates without the `undefined variable 'novalkun'` failure seen on the earlier wgnord bot backport.
- Metadata-only and low risk; `mergeStateStatus` is CLEAN.

Heads-up for the merger: the merge-bot can't merge this one, since `static-server` has no maintainers registered on `release-26.05` until this backport lands, so a committer needs to merge it.

Reviewed-by: novalkun <novalkun@users.noreply.github.com>
