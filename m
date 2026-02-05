From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDunePackage: the OCaml compiler is being detected as a runtime dependency for some packages
Date: Thu, 05 Feb 2026 19:30:17 +0000
Message-ID: <484653.c3855778812@nixpkgs.nixlore.dev>
In-Reply-To: <484653@nixpkgs.nixlore.dev>
References: <484653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484653#issuecomment-3855778812
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, is there a use for an OCaml library without the OCaml compiler that has been used for compiling it? (this is a genuine question)

Yes, when I deploy a binary (or several binaries, compiled with different ocaml compiler versions) I don't want the compiler ending up on the system. Sometimes I might be size constrained.
