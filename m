From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Thu, 04 Sep 2025 21:45:00 +0000
Message-ID: <439258.c3255854095@nixpkgs.nixlore.dev>
In-Reply-To: <439258@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#issuecomment-3255854095
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I *completely* understand the concerns and shivers here, *especially* since this isn't a very popular architecture anymore :sweat_smile:.

I'd be fine with keeping this a draft for now. I remember that I started looking into this because *some* Haskell package got pulled in *somewhere* while building things beyond the basic `stdenv`.

> I think the most promising solution for increasing is using the fact that we can cross compile GHC 9.4 completely. The idea would be to create “haskell bootstrap tools” archives from that for other platforms. This would also solve the issue for riscv64-linux etc. However, this is an unproven theory at the moment.

Is there an issue / existing discussion for this somewhere? Would love to know if that idea ever gets somewhere, so I can adjust this accordingly.
