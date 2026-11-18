From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedimint: 0.7.1 -> 0.13.0
Date: Wed, 18 Nov 2026 13:16:27 +0000
Message-ID: <490008.c6979679862@nixpkgs.nixlore.dev>
In-Reply-To: <490008@nixpkgs.nixlore.dev>
References: <490008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490008#issuecomment-6979679862
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up that a rust hook change happened since this PR was opened (#537108), so it needs rust-jemalloc-sys (and probably zstd and sqlite) added to buildInputs or else it will fail to build on current master.
