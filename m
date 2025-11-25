From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hercules-ci-agent: Fix build on aarch64-darwin
Date: Tue, 25 Nov 2025 12:07:02 +0000
Message-ID: <463879.c3575332147@nixpkgs.nixlore.dev>
In-Reply-To: <463879@nixpkgs.nixlore.dev>
References: <463879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463879#issuecomment-3575332147
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's quite unsatisfactory to have such a targeted and unprincipled hack without any path forward to remove it anytime soon.

If older compilers are not affected by this, can't we just build `hercules-ci-agent` with GHC 9.8.4 for now?
