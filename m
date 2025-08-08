From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup.sh: fix isMachO detection after bash-5.3 update
Date: Fri, 08 Aug 2025 22:28:49 +0000
Message-ID: <432097.c3169450230@nixpkgs.nixlore.dev>
In-Reply-To: <432097@nixpkgs.nixlore.dev>
References: <432097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432097#issuecomment-3169450230
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we should rather use `head -c` for correctness. It reads bytes according to the `head` manpage rather than `read` which reads characters.
