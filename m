From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffutils: fix pkgsStatic build
Date: Tue, 03 Nov 2026 00:33:42 +0000
Message-ID: <581205.r5745412182@nixpkgs.nixlore.dev>
In-Reply-To: <581205@nixpkgs.nixlore.dev>
References: <581205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581205#pullrequestreview-5745412182
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

see also: https://github.com/NixOS/nixpkgs/pull/569499 (but it's not mergable as-is -- needs a rebase)

i can confirm `gl_cv_have_weak=no` fixes `pkgsStatic.diffutils`. the other PR restricts this to `isStatic && isMusl` -- i'm not sure which is "more correct", but i expect it's safer to "wrongly" set `gl_cv_have_weak=no` than to wrongly omit it, so the approach in your PR makes sense to me.

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
