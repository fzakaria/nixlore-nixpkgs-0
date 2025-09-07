From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.*: only set LANG if necessary
Date: Sun, 07 Sep 2025 17:14:46 +0000
Message-ID: <440746.c3263915950@nixpkgs.nixlore.dev>
In-Reply-To: <440746@nixpkgs.nixlore.dev>
References: <440746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440746#issuecomment-3263915950
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expanded upon that change now, only setting `LANG` at all if we think it's needed.

- [x] armv7l musl cross, buildPackages, `enableDocs = false`
- [x] armv7l musl cross, buildPackages, `enableDocs = true`
- [x] armv7l musl cross, `pkgsHostTarget`, `enableDocs = false`
- [x] armv7l musl cross, `pkgsHostTarget`, `enableDocs = true`
- [x] pkgsMusl

(Why *did* I rebase this on master though…)
