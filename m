From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0-unstable-2025-05-04 -> 13.0.1
Date: Fri, 08 Aug 2025 17:00:19 +0000
Message-ID: <431307.c3168710426@nixpkgs.nixlore.dev>
In-Reply-To: <431307@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307#issuecomment-3168710426
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically make the Linux-specific dependencies in pkgs/kde actually conditional on Linux, and then possibly add more precise `meta.platforms` and make the auto-dep logic in `mkKdeDerivation` consider that (probably via `availableOn`).
