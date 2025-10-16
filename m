From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghc_filesystem
Date: Thu, 16 Oct 2025 05:52:19 +0000
Message-ID: <451580.c3409278929@nixpkgs.nixlore.dev>
In-Reply-To: <451580@nixpkgs.nixlore.dev>
References: <451580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451580#issuecomment-3409278929
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that doesn't surprise me; that's usually the cause of this kind of error, especially on a package that's updated this infrequently. I put up a PR to disable the warning (which was introduced in Clang 21), which fixes the build
