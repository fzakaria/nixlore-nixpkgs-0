From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu: 1.12.12 -> 1.12.13
Date: Sat, 13 Sep 2025 15:42:14 +0000
Message-ID: <442615.c3288545214@nixpkgs.nixlore.dev>
In-Reply-To: <442615@nixpkgs.nixlore.dev>
References: <442615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442615#issuecomment-3288545214
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking through the changelog, it looks like it now supports the system version of `libfmt` so let's just use that instead of building the vendored version. There's also a "build tests" flag that we should make dependent on `doChecks`.
