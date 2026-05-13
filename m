From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport 25.11] macaulay2: init at 1.26.05
Date: Wed, 13 May 2026 23:52:37 +0000
Message-ID: <519886.c4446104334@nixpkgs.nixlore.dev>
In-Reply-To: <519886@nixpkgs.nixlore.dev>
References: <519886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519886#issuecomment-4446104334
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah the `4ti2` executables are in `PATH` but when it tries running `markov -h` it gets a non-zero exit code (related to https://github.com/NixOS/nixpkgs/pull/519886#issuecomment-4446079659)  and gives up.
