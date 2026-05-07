From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim: deprecate and move os and cpu to stdenv.targetPlatform.nim
Date: Thu, 07 May 2026 21:13:19 +0000
Message-ID: <513302.c4401191658@nixpkgs.nixlore.dev>
In-Reply-To: <513302@nixpkgs.nixlore.dev>
References: <513302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513302#issuecomment-4401191658
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stdenv.hostPlatform.cpu` seems to be incorrect and breaks `nim.nim.nimTarget` eval. Proposed the possible fix as:
- https://github.com/NixOS/nixpkgs/pull/517810
