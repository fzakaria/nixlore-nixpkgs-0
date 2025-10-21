From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/by-name-overlay: remove optimization TODO
Date: Tue, 21 Oct 2025 18:34:11 +0000
Message-ID: <454148.c3428723775@nixpkgs.nixlore.dev>
In-Reply-To: <454148@nixpkgs.nixlore.dev>
References: <454148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454148#issuecomment-3428723775
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I don’t know about 20% slower evaluation of a single package to buy <3% faster evaluation for the entire thing…

Perhaps we could do the `deepSeq` in the release jobset stuff, so that CI and Hydra benefit from it without impacting users.
