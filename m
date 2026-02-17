From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: disable static output on windows
Date: Tue, 17 Feb 2026 19:55:13 +0000
Message-ID: <490607.c3916784889@nixpkgs.nixlore.dev>
In-Reply-To: <490607@nixpkgs.nixlore.dev>
References: <490607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490607#issuecomment-3916784889
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes `pkgsCross.ucrt64.zlib` on staging-next for me, so let's do it and then iterate on a better solution in the other PR.
