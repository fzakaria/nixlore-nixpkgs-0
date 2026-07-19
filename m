From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coq-lsp: include `pet-server` and wrap all binaries
Date: Sun, 19 Jul 2026 00:26:11 +0000
Message-ID: <542897.c5013502690@nixpkgs.nixlore.dev>
In-Reply-To: <542897@nixpkgs.nixlore.dev>
References: <542897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542897#issuecomment-5013502690
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've forgotten why we use propagtedBuildInputs here.

Yeah, I assumed it must have been for some reason, but I don't think it's load bearing, I think `buildInputs` would work too, lol
