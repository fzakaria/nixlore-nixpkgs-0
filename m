From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: simplify arguments & explain --shared & --static
Date: Sat, 21 Feb 2026 11:08:53 +0000
Message-ID: <490608.r3835486626@nixpkgs.nixlore.dev>
In-Reply-To: <490608@nixpkgs.nixlore.dev>
References: <490608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490608#pullrequestreview-3835486626
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've built `minizip` and `pngcheck`, and visually inspected `zlib` output.

Given that the changes mostly amount to inlining the fact that `static = true` I wouldn't expect this to break anything.

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
