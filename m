From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsnav: fix build
Date: Sat, 14 Nov 2026 17:46:59 +0000
Message-ID: <588267.c6881688075@nixpkgs.nixlore.dev>
In-Reply-To: <588267@nixpkgs.nixlore.dev>
References: <588267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588267#issuecomment-6881688075
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if i delete the lerp definitions, i get a `implicit declaration of function 'lerp'` error `vmath.c`, however `src/vmath/vmath.c` already has `#include <math.h>`

can you write the patch, open a pr upstream and link it here?
