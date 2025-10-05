From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.primp: mark as broken (requires outdated and unsecure version of boringssl)
Date: Sun, 05 Oct 2025 21:17:06 +0000
Message-ID: <448952.c3369336586@nixpkgs.nixlore.dev>
In-Reply-To: <448952@nixpkgs.nixlore.dev>
References: <448952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448952#issuecomment-3369336586
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If there is no plan to resolve this from upstreams side, what point is there to keep this around? Is this in an optional dependency chain we can cut out?

[I explicitly asked whether they planned to bump `boringssl`](https://github.com/0x676e67/boring2/issues/90#issuecomment-3211061593) and the `boring-sys` crate maintainer said:

> It depends on Cloudflare and the internal version they use. That one is stable. The latest version, however, has undergone huge changes in its project structure, and upgrading would mean refactoring the patches—which would be a nightmare.
from: https://github.com/cloudflare/boring/issues/340
