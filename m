From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: fix eval report with formatting changes
Date: Fri, 24 Oct 2025 17:28:33 +0000
Message-ID: <455235.c3444191442@nixpkgs.nixlore.dev>
In-Reply-To: <455235@nixpkgs.nixlore.dev>
References: <455235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455235#issuecomment-3444191442
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While this works, we should fix it on the producer side too.

Yeah, the producer is essentially `release.nix`, so this would interact with whatever hydra is doing.
