From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deal: skip missing docstring-parser tests
Date: Wed, 21 Oct 2026 15:57:37 +0000
Message-ID: <576491.c6320364255@nixpkgs.nixlore.dev>
In-Reply-To: <576491@nixpkgs.nixlore.dev>
References: <576491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576491#issuecomment-6320364255
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There we go, just had to rerun it again. Probably some capacity issue in GHA. `pysfcgal` is failing due to `sfcgal` build failure, unrelated to this PR.
