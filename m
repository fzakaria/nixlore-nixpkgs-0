From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc16: 16.1.0 -> 16.2.0
Date: Fri, 07 Aug 2026 14:34:04 +0000
Message-ID: <550182.c5218376179@nixpkgs.nixlore.dev>
In-Reply-To: <550182@nixpkgs.nixlore.dev>
References: <550182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550182#issuecomment-5218376179
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh ha, we were testing this at the same time with the same diff. can confirm we've run test builds for `gcc16`, `gccgo16`, `gnat16`, and `gfortran16` on x86_64-linux (but cannot update `gnat-bootstrap16` since https://github.com/alire-project/GNAT-FSF-builds/releases doesn't yet have gnat 16.2.0), and everything seems fine.

also review requesting the gcc team
