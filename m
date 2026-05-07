From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: use jemalloc from Nixpkgs
Date: Thu, 07 May 2026 10:47:54 +0000
Message-ID: <517400.c4396433512@nixpkgs.nixlore.dev>
In-Reply-To: <517400@nixpkgs.nixlore.dev>
References: <517400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517400#issuecomment-4396433512
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would guess the vendored build is statically linked and so won't show up in ldd.
