From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] picolibc: use stdenvNoLibc + depsBuildBuild; top-level: picolibc as a libc; lib/systems: add picolibc
Date: Mon, 06 Jul 2026 17:24:54 +0000
Message-ID: <537028.c4895719926@nixpkgs.nixlore.dev>
In-Reply-To: <537028@nixpkgs.nixlore.dev>
References: <537028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537028#issuecomment-4895719926
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lzcunt yeah, if you know a way to remove the hack it would be nice. This does work but the only difference I noted is that you had used `meson` instead of `buildPackage.meson`—tho you mentioned these should be resolving to the same thing.
