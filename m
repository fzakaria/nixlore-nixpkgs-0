From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freebsd: correctly don't assume packages will build for platforms other than freebsd
Date: Thu, 10 Sep 2026 10:15:01 +0000
Message-ID: <561756.c5616970255@nixpkgs.nixlore.dev>
In-Reply-To: <561756@nixpkgs.nixlore.dev>
References: <561756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561756#issuecomment-5616970255
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks fairly good on Hydra, though a couple failures remain:
https://hydra.nixos.org/eval/1829035?filter=freebsd.#tabs-still-fail
(and might be worth considering when we're at it)
