From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovmf: refactor variants into package set
Date: Thu, 21 May 2026 16:04:41 +0000
Message-ID: <522698.c4510144540@nixpkgs.nixlore.dev>
In-Reply-To: <522698@nixpkgs.nixlore.dev>
References: <522698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522698#issuecomment-4510144540
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I guess that was the solution all along. I would still like to see this moved outside `pkgs/applications`, though. `default.nix` can be individual files in `by-name` that call a `makeOVMF` function that resides in `build-support`. It's slightly more portable than the old style of defining multiple packages.
