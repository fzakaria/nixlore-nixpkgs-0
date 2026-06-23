From: "HypertextEye" <HypertextEye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openblas
Date: Tue, 23 Jun 2026 20:40:36 +0000
Message-ID: <534670.c4783271030@nixpkgs.nixlore.dev>
In-Reply-To: <534670@nixpkgs.nixlore.dev>
References: <534670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534670#issuecomment-4783271030
X-GitHub-Login: HypertextEye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be a race condition. When I updated my flake I had to build openblas-i686 locally (as well as everything in the dependency chain between lutris/bottles and openblas) and the build was successful. The entire process was about an hour on my system (i7 6700K with 32 GB ram).
