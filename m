From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchPnpmDeps: fetch all deps on pnpm 12.7+
Date: Fri, 09 Oct 2026 18:34:54 +0000
Message-ID: <572207.c6086969554@nixpkgs.nixlore.dev>
In-Reply-To: <572207@nixpkgs.nixlore.dev>
References: <572207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572207#issuecomment-6086969554
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No large lockfile needed I think. One more optional dep in `pnpm_12_v4` should cover it.

To pick something arbitrary, `@unrs/resolver-binding-win32-arm64-msvc@1.12.2` is in authelia's lockfile, is win32/arm64 only, and adds ~1 MB to the fetch (vs ~466 MB for `authelia-deps`)
