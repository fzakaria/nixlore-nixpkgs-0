From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPlatform.importCargoLock: invalid `CARGO_PKG_README` references above the sub-manifest source
Date: Fri, 20 Nov 2026 16:04:07 +0000
Message-ID: <590893.c7044243638@nixpkgs.nixlore.dev>
In-Reply-To: <590893@nixpkgs.nixlore.dev>
References: <590893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590893#issuecomment-7044243638
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seem like a Trouble bug. They reference a readme that is outside the root of their crate. In the repo itself, the README is in the repo root, but the crate is in a subdirectory.
