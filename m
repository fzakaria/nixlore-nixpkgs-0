From: "IMbackK" <IMbackK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Mon, 25 Aug 2025 15:25:33 +0000
Message-ID: <427944.c3220728942@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3220728942
X-GitHub-Login: IMbackK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using gfx9-generic for gfx906 is very bad from a performance standpoint, unlike gfx10.3_generic and gfx12_generic which lose nothing on any device and gfx11_generic which "only" looses some vgprs on gfx1100, gfx9-generic looses a bunch of performance critical instructions on gfx906.
