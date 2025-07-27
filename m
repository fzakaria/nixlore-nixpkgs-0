From: "jakobkukla" <jakobkukla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nscd: DNS leaks through namespaces
Date: Sun, 27 Jul 2025 11:39:20 +0000
Message-ID: <428554.c3124331157@nixpkgs.nixlore.dev>
In-Reply-To: <428554@nixpkgs.nixlore.dev>
References: <428554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428554#issuecomment-3124331157
X-GitHub-Login: jakobkukla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what the best solution is. That's why I created this issue. Afaik there is no open issue in nixpkgs that discusses this problem and to some extend this is a NixOS specific problem (as most modern issues abandoned nscd long ago). Sure, adding some kind of namespace support in nsncd could be a solution. But I feel like the actual issue here is that NSS should respect namespaces and on NixOS this is currently not the case. This, of course, coincides with the fact that we use nsncd for NSS handling.

I just wanted to get a few opinions on how to solve this (especially from you and @picnoir as both of you have done a lot of work in that domain, thank you for that :) ). If you feel like this is solely an upstream issue, feel free to close this.
