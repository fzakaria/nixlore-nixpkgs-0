From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lsdvd: 0.17 -> 0.21; enable on darwin
Date: Sat, 14 Nov 2026 01:31:01 +0000
Message-ID: <584774.rc4570581565@nixpkgs.nixlore.dev>
In-Reply-To: <584774.rc4569034164@nixpkgs.nixlore.dev>
References: <584774@nixpkgs.nixlore.dev> <584774.rc4569034164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584774#discussion_r4570581565
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsdvd/fix-clang-build.patch b/pkgs/by-name/ls/lsdvd/fix-clang-build.patch

Not sure I follow the concern, and I'm sorry if I'm saying obvious things, but: `static` in C means "private to this unit". This helper is not used elsewhere - nor should it be used elsewhere, so `static` seems like the right choice to me.

But yeah, it would work either way.
