From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] provide client packages for all mysql-ish database flavours
Date: Mon, 29 Jun 2026 17:23:21 +0000
Message-ID: <535075.c4835232237@nixpkgs.nixlore.dev>
In-Reply-To: <535075@nixpkgs.nixlore.dev>
References: <535075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535075#issuecomment-4835232237
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't we do the same for postgresql? WDYT @NixOS/postgres?

Not opposed to reviewing that, if someone wants to do the work. Unfortunately PostgreSQL's build system will very likely require us to just write another package expression for it. But this might be a chance to get started on using the new meson build system PostgreSQL has since v17 or so.
