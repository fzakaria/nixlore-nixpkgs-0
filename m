From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugstalker: use system oniguruma, enable __structuredAttrs
Date: Mon, 09 Nov 2026 12:42:37 +0000
Message-ID: <585144.r5825983494@nixpkgs.nixlore.dev>
In-Reply-To: <585144@nixpkgs.nixlore.dev>
References: <585144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585144#pullrequestreview-5825983494
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! Since #537108, `cargoSetupHook` sets `RUSTONIG_SYSTEM_LIBONIG=1`, so `onig_sys` now requires a system oniguruma via `pkg-config`. Adding just the inputs matches how #537108 fixed `bat`.

Nit: could you mention `__structuredAttrs = true` in the description, since it isn't about `oniguruma`?

LGTM.

Reviewed-by: jacg <jacg@users.noreply.github.com>
