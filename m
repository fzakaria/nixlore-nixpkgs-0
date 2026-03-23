From: "arthuraa" <arthuraa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.VST: 2.15 -> 2.16
Date: Mon, 23 Mar 2026 16:21:56 +0000
Message-ID: <495033.c4111901817@nixpkgs.nixlore.dev>
In-Reply-To: <495033@nixpkgs.nixlore.dev>
References: <495033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495033#issuecomment-4111901817
X-GitHub-Login: arthuraa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I enabled the flags unconditionally and removed the corresponding Makefile patching. @proux01 and @vbgl, do you think we need to add our own range checks here? We could pull the ranges from OPAM, but I would be OK with leaving things the way they are.
