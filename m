From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.asn1ate: migrate to pyproject
Date: Thu, 04 Jun 2026 07:47:05 +0000
Message-ID: <527557.c4620095525@nixpkgs.nixlore.dev>
In-Reply-To: <527557@nixpkgs.nixlore.dev>
References: <527557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527557#issuecomment-4620095525
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we should at least try to confirm that it still works...

I tested it in depth and it turns out it falls apart at runtime. Should we mark this as broken or drop the whole thing (including dependents)? (import check works bc `__init__.py` does nothing)
