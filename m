From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] libpqxx: Only override stdenv for GCC, not for clang
Date: Sat, 22 Aug 2026 14:43:40 +0000
Message-ID: <555183.c5380972283@nixpkgs.nixlore.dev>
In-Reply-To: <555183@nixpkgs.nixlore.dev>
References: <555183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555183#issuecomment-5380972283
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I'm backporting them because Hydra pins stable Nixpkgs for its own CI, and I want to stop the Darwin build from regressing.
