From: "cassandracomar" <cassandracomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.sphinx
Date: Tue, 26 Aug 2025 19:48:30 +0000
Message-ID: <424657.c3225524767@nixpkgs.nixlore.dev>
In-Reply-To: <424657@nixpkgs.nixlore.dev>
References: <424657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424657#issuecomment-3225524767
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect hydra is building the package single-threaded as the only users of those ports are other tests.
