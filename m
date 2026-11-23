From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocqPackages.rocq-elpi: 3.5.0 -> 3.7.0
Date: Mon, 23 Nov 2026 12:14:35 +0000
Message-ID: <592081.c7100720414@nixpkgs.nixlore.dev>
In-Reply-To: <592081@nixpkgs.nixlore.dev>
References: <592081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592081#issuecomment-7100720414
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this break HB?

       > ROCQ compile HB/structures.v
       > File "./HB/structures.v", line 313, characters 15-15:
       > Error:
       > File "/build/source/HB/common/log.elpi", line 237, characters 0-73
       > Typechecker: log.private.coq.vernac.comment has an existential type, which is not supported:
       > the type variable A occurs in its arguments but not in its result type.
