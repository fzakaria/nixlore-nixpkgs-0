From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "nixos/nixpkgs.config: make use of the module defined in config
Date: Sun, 09 Aug 2026 16:05:40 +0000
Message-ID: <523622.c5232449797@nixpkgs.nixlore.dev>
In-Reply-To: <523622@nixpkgs.nixlore.dev>
References: <523622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523622#issuecomment-5232449797
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would it make sense to switch to using the nixpkgs ref defined in `ci/pinned.json`?

Nope, that would just make them test the pinned nixpkgs and not the actual changes to the config logic.
