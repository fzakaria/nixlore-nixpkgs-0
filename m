From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yajl: add bin & dev outputs
Date: Mon, 26 Jan 2026 12:14:47 +0000
Message-ID: <482332.c3799275915@nixpkgs.nixlore.dev>
In-Reply-To: <482332@nixpkgs.nixlore.dev>
References: <482332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482332#issuecomment-3799275915
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All direct dependencies of `yajl` (found with `git grep yajl,`) build, except `lua{51,52,53,54,jit}Packages.lua-yajl` which are now fixed.
