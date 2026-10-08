From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: drop the msg about structuredAttrs being enabled
Date: Thu, 08 Oct 2026 13:28:54 +0000
Message-ID: <571700.c6060944351@nixpkgs.nixlore.dev>
In-Reply-To: <571700@nixpkgs.nixlore.dev>
References: <571700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571700#issuecomment-6060944351
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Such a simple statement might encourage people to just blindly enable it (which probably works in 90%+ of the cases), but it can cause subtle problems with flag arrays and array expansions in bash code and such.
> 
> Also, this will cause spam on some low-level helper functions that are definitely not trivially fixed by adding a single line to a package, e.g. https://github.com/NixOS/nixpkgs/pull/498938 / https://github.com/NixOS/nixpkgs/pull/556579

Hmm, would you rather that we just don't print anything then?
