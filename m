From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] node-red: fix cross compilation
Date: Fri, 27 Mar 2026 22:33:46 +0000
Message-ID: <504093.r4024008239@nixpkgs.nixlore.dev>
In-Reply-To: <504093@nixpkgs.nixlore.dev>
References: <504093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504093#pullrequestreview-4024008239
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, shouldn't you just get rid of the `${}` altogether and just call jq since `postPatch` will have `jq` on the `$PATH` already since it is provided by `nativeBuildInputs` ? Why are we using `${}` at all in `postPatch`?
