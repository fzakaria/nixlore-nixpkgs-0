From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: pin pnpm to v10
Date: Mon, 08 Jun 2026 21:16:36 +0000
Message-ID: <529495.c4653626778@nixpkgs.nixlore.dev>
In-Reply-To: <529495@nixpkgs.nixlore.dev>
References: <529495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529495#issuecomment-4653626778
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unpinning pnpm is generally not a good idea as pnpm breaks with major versions fairly frequently. Since upstreams often do not track pnpm as closely as nixpkgs, it is a good idea to pin to whatever upstream uses rather than unpinning.
