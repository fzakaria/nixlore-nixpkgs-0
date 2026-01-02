From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: julia
Date: Fri, 02 Jan 2026 22:41:23 +0000
Message-ID: <475534.c3706392564@nixpkgs.nixlore.dev>
In-Reply-To: <475534@nixpkgs.nixlore.dev>
References: <475534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475534#issuecomment-3706392564
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Speaking of Hydra, who needs search when URLs are guessable

https://hydra.nixos.org/job/nixpkgs/unstable/julia_112.x86_64-linux

It looks like the failure like that is caused just by the GCC15 now defaulting to year-23 standards, which breaks `configure` of one of the dependencies. 

Not sure if any Julia version builds simply by forcing the standard version back to year-17…
