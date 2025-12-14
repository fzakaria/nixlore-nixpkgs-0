From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why is promtail under loki package?
Date: Sun, 14 Dec 2025 08:46:43 +0000
Message-ID: <462854.c3650490874@nixpkgs.nixlore.dev>
In-Reply-To: <462854@nixpkgs.nixlore.dev>
References: <462854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462854#issuecomment-3650490874
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ehhh it's actually pretty straightforward to build one package with multiple outputs in ~4 lines of code.

That very much depends on the package. Multiple outputs are extremely messy to work with on certain monorepo-style upstreams, especially if they do weird linking shenanigans or have custom build systems. Not saying this is the case here, but 1-4 lines of Nix code will not be the case for a good number of packages.
