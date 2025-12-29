From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: use rev instead of tag
Date: Mon, 29 Dec 2025 14:45:56 +0000
Message-ID: <475060.c3696723548@nixpkgs.nixlore.dev>
In-Reply-To: <475060@nixpkgs.nixlore.dev>
References: <475060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475060#issuecomment-3696723548
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect that the intention is to download `https://github.com/postgres/postgres/archive/REL_18_1.tar.gz` rather than `https://github.com/postgres/postgres/archive/refs/tags/REL_18_1.tar.gz`.

Nope, that's not the intention. The code is exactly as intended.

We want to use the tag - but for a few days before each new release, we pin a specific commit instead of the tag.
