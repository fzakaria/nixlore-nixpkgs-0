From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd.mkDerivation: fix meta when custom meta is set
Date: Sun, 23 Aug 2026 10:23:25 +0000
Message-ID: <550620.c5385508828@nixpkgs.nixlore.dev>
In-Reply-To: <550620@nixpkgs.nixlore.dev>
References: <550620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550620#issuecomment-5385508828
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, this introduced hundreds of `freebsd.**-linux` and `freebsd.**-darwin` (!) jobs on Hydra.  Do they really make sense to build?  (And will someone maintain this combination?)  Large part of them fail, too.
