From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: simplify arguments & explain --shared & --static
Date: Sat, 21 Feb 2026 17:22:34 +0000
Message-ID: <490608.c3939122792@nixpkgs.nixlore.dev>
In-Reply-To: <490608@nixpkgs.nixlore.dev>
References: <490608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490608#issuecomment-3939122792
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've built `minizip` and `pngcheck`, and visually inspected `zlib` output.

Thanks for the approval and for testing.
 
> Given that the changes mostly amount to inlining the fact that `static = true` I wouldn't expect this to break anything.

I am too optimistic, since this PR has been here for a while, so I'm merging.
