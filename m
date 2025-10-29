From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.mingwW64.libxcb: fix build
Date: Wed, 29 Oct 2025 11:43:59 +0000
Message-ID: <456656.c3461096976@nixpkgs.nixlore.dev>
In-Reply-To: <456656@nixpkgs.nixlore.dev>
References: <456656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456656#issuecomment-3461096976
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you know why I'm getting packages marked as broken through nixpkgs-review-gha?

You'd have to build with `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1` due to a dependency (`libpthread-stubs`).
