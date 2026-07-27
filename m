From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deno: de-vendor lcms2, zstd, sqlite, libz
Date: Mon, 27 Jul 2026 16:32:25 +0000
Message-ID: <545634.c5093998676@nixpkgs.nixlore.dev>
In-Reply-To: <545634@nixpkgs.nixlore.dev>
References: <545634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545634#issuecomment-5093998676
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We can also remove the `__vendored_zlib_ng` build feature and properly de-vendor zlib.
> 
> As in, you'll add that to this PR?

Yes. I didn't have this on my radar until today and want to better understand what's happening regarding zlib before committing it.
