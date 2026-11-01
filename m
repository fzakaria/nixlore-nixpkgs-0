From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polars: 1.42.1 -> 2.1.0, use mold linker
Date: Sun, 01 Nov 2026 22:48:32 +0000
Message-ID: <581981.c6565051531@nixpkgs.nixlore.dev>
In-Reply-To: <581981@nixpkgs.nixlore.dev>
References: <581981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581981#issuecomment-6565051531
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my main build machine for the polars PR I tested it with an alternative linker (in my case I used Wild) and I did not see much build time improvements. I can try it on my faster work machine to see if maybe I'm bottlenecked or something.
