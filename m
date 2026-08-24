From: "hesprs" <hesprs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.3.13 -> 1.4.0
Date: Mon, 24 Aug 2026 10:04:05 +0000
Message-ID: <519796.c5393657935@nixpkgs.nixlore.dev>
In-Reply-To: <519796@nixpkgs.nixlore.dev>
References: <519796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519796#issuecomment-5393657935
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All failures explained, to proceed:

1. Mark `kilo` (already broken, maintainer irresponsive) and `cyberstrike` (already broken, never built on the other two platforms) as broken.
2. Update the `outputHash` of `anytype`'s `node_module`.
3. Merge.

Building Bun from source is unnecessary (I think), since they all lead to the same final failures.
