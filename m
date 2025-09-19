From: "elpdt852" <elpdt852@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-snapshotter: 0.2.1 -> 0.3.0
Date: Fri, 19 Sep 2025 12:43:07 +0000
Message-ID: <435744.c3312057361@nixpkgs.nixlore.dev>
In-Reply-To: <435744@nixpkgs.nixlore.dev>
References: <435744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435744#issuecomment-3312057361
X-GitHub-Login: elpdt852
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there's two separate issues:
1. We introduced a dependency to package.nix (`globset`) which breaks this expression
2. We introduced IFD via `callPackage "${src}/..."`

Apologies for both. I'll go ahead and fix these and reply back to the thread with a PR.
