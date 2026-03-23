From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.qtmultimedia: move NIX_LDFLAGS into env for structuredAttrs
Date: Mon, 23 Mar 2026 12:46:20 +0000
Message-ID: <502552.c4110358519@nixpkgs.nixlore.dev>
In-Reply-To: <502552@nixpkgs.nixlore.dev>
References: <502552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502552#issuecomment-4110358519
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving an env variable into env generally doesn't change eval if `__structuredAttrs` is not true.

I've avoided replacing `optionalString` with `optionalAttrs`, which would have caused rebuilds.
