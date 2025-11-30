From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luacov: fix HTML report generation
Date: Sun, 30 Nov 2025 14:06:39 +0000
Message-ID: <466150.c3592578491@nixpkgs.nixlore.dev>
In-Reply-To: <466150@nixpkgs.nixlore.dev>
References: <466150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466150#issuecomment-3592578491
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is because datafile relies on the specific structure of the usual LuaRocks directory to scan for files, which nixpkgs messes with.

could you explain ? maybe it's worth fixing datafile instead. 
Also anyway we can test the package ?
