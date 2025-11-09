From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-25.05] perlPackages.XMLSAX: fix cross-compilation; fix building on non-default perl
Date: Sun, 09 Nov 2025 01:56:59 +0000
Message-ID: <459929.c3507306357@nixpkgs.nixlore.dev>
In-Reply-To: <459929@nixpkgs.nixlore.dev>
References: <459929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459929#issuecomment-3507306357
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "PR / Build / darwin: shell (pull_request_target)" failure is due to a spurious network failure in the Cachix step. It should be re-run.
