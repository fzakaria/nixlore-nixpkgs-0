From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng: drop ocaml <=4.08
Date: Wed, 05 Nov 2025 15:55:36 +0000
Message-ID: <427222.c3492024974@nixpkgs.nixlore.dev>
In-Reply-To: <427222@nixpkgs.nixlore.dev>
References: <427222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427222#issuecomment-3492024974
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit surprised that the Coq versions had more discussion. I'm fine with pinning an old version of nixpkgs in order to test older versions of OCaml in dune, however I would like to ask: What was the point of this change?

If it was about reducing maintenance burdens, then what exactly was the burden so that this change is at least better motivated. I don't see any burden at the moment...

Maybe the other @NixOS/ocaml (+ @vbgl) maintainers can chime in too.
