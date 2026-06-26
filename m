From: "kacper-uminski" <kacper-uminski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers: add kacper-uminski, pyml: 20231101 -> 20250807, infer: init at 1.3.0, codechecker: 6.24.0 -> 6.28.0
Date: Fri, 26 Jun 2026 14:37:37 +0000
Message-ID: <535237.c4810570487@nixpkgs.nixlore.dev>
In-Reply-To: <535237@nixpkgs.nixlore.dev>
References: <535237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535237#issuecomment-4810570487
X-GitHub-Login: kacper-uminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure! I added `__structuredAttrs = true;` to codechecker as well (and added myself as a maintainer). ~~Pyml failed to build with some python errors when I tried to add `__structuredAttrs` there.~~

Never mind, I cannot reproduce this again. It all builds fine with `__structuredAttrs = true;` in pyml too. :)
