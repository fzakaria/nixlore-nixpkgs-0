From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapyplutosdr: fix build for cmake 4
Date: Thu, 09 Oct 2025 15:18:50 +0000
Message-ID: <450312.c3386236599@nixpkgs.nixlore.dev>
In-Reply-To: <450312@nixpkgs.nixlore.dev>
References: <450312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450312#issuecomment-3386236599
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oops, sorry, I fixed a bunch of SDR libraries today and cherry-picked the commits into separate PR branches, and I didn't notice that this package also has a dependency on libad9361. With either of the libad9361 PRs, it builds fine though.
