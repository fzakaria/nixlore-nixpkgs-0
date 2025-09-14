From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code: 0.0.6 -> 0.0.11
Date: Sun, 14 Sep 2025 06:09:58 +0000
Message-ID: <442446.c3289254384@nixpkgs.nixlore.dev>
In-Reply-To: <442446@nixpkgs.nixlore.dev>
References: <442446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442446#issuecomment-3289254384
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why `jq` input added to `nativeBuildInputs` isn't available during `postPatch`

I think we can try using ${jq}/bin/jq. If that still doesn't work, we'll need to mark it as broken on the Darwin platform :(
