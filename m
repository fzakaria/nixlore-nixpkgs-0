From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: fix in combination with __structuredAttrs
Date: Sat, 26 Jul 2025 12:19:04 +0000
Message-ID: <428430.c3121733685@nixpkgs.nixlore.dev>
In-Reply-To: <428430@nixpkgs.nixlore.dev>
References: <428430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428430#issuecomment-3121733685
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My proposal was not that the adapter would move it. It would append to `NIX_CFLAGS_COMPILE` if it's already there and create or append to `env.NIX_CFLAGS_COMPILE` otherwise. However I think your approach of checking for `__structuredAttrs` has even less potential for breakage and hence might be preferable.
