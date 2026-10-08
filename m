From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osm2pgsql,tilemaker: use lua5_5
Date: Thu, 08 Oct 2026 07:04:50 +0000
Message-ID: <571454.c6054478578@nixpkgs.nixlore.dev>
In-Reply-To: <571454@nixpkgs.nixlore.dev>
References: <571454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571454#issuecomment-6054478578
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I can add `# XXX: check upstream Lua version` to help make sure maintainers don’t forget to try and bump the Lua dependency?

Why not? But don't bother if it's too much hassle. Normally, seeing a packageX_Y among the dependencies *should* be enough to make us maintainers check.

Anyhow, fine by me, thanks for the explanation. Btw, the best discussion about this issue seems to be https://github.com/NixOS/nixpkgs/issues/323083 if I'm not mistaken, with this idea first coming from [this comment](https://github.com/NixOS/nixpkgs/issues/323083#issuecomment-4316141525). Anyway, that is the thread that makes me understand and agree with the change.
