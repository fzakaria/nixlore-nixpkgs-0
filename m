From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colmena: allow `makeHive` without pinning
Date: Fri, 04 Dec 2026 21:49:37 +0000
Message-ID: <597178.r6197345388@nixpkgs.nixlore.dev>
In-Reply-To: <597178@nixpkgs.nixlore.dev>
References: <597178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597178#pullrequestreview-6197345388
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, only one nit: do we want to do `pkgs.colmena.lib.makeHive` as shown in the upstream issue or `pkgs.colmena.makeHive`?

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
