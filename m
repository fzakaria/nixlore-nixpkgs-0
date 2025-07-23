From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux: only throw with aliases enabled
Date: Wed, 23 Jul 2025 14:36:01 +0000
Message-ID: <427243.c3108929135@nixpkgs.nixlore.dev>
In-Reply-To: <427243@nixpkgs.nixlore.dev>
References: <427243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427243#issuecomment-3108929135
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's what I mean by that. Once the in-tree use of `pkgsi686Linux` can be handled by something else (cross, multilib, whatever), then we still have a top-level attribute `pkgsi686Linux`. Ofc, we can just remove it, but we could also move it to a variant to be less of a breaking change.
