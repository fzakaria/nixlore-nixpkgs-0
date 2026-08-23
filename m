From: "MarkusZoppelt" <MarkusZoppelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncspot: 1.3.4 -> 1.4.0
Date: Sun, 23 Aug 2026 18:55:50 +0000
Message-ID: <555433.c5387873433@nixpkgs.nixlore.dev>
In-Reply-To: <555433@nixpkgs.nixlore.dev>
References: <555433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555433#issuecomment-5387873433
X-GitHub-Login: MarkusZoppelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think `withCover` could default to `true` now that the image rendering is just another crate, and not an external program (if I understood correctly).

@liff: Yeah, no estra runtime dep anymore. I'd still leave it off/default in this PR to match upstream: https://github.com/hrkfdn/ncspot/blob/1a36310f71e1b84ed72b1257d8b56d7d3e6cb716/Cargo.toml#L101-L102
