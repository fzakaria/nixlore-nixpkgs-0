From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salmon: fix license
Date: Thu, 17 Sep 2026 11:21:15 +0000
Message-ID: <564174.c5713512700@nixpkgs.nixlore.dev>
In-Reply-To: <564174@nixpkgs.nixlore.dev>
References: <564174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564174#issuecomment-5713512700
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation is for salmon version 1.12.1 (in c++) which is GPL3 licensed.
It seems like the license change happened with the rust rewrite with salmon version 2.0.
So this change looks wrong.

Quoting <https://github.com/COMBINE-lab/salmon/releases/tag/v2.0.0>:
> - Now BSD-3-Clause licensed (was GPL-3.0).
