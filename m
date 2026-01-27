From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: fix python installation in sandbox
Date: Tue, 27 Jan 2026 11:29:37 +0000
Message-ID: <483150.c3804633903@nixpkgs.nixlore.dev>
In-Reply-To: <483150@nixpkgs.nixlore.dev>
References: <483150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483150#issuecomment-3804633903
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 483150` Commit: `f044f1e767183276779eb93e7bfd842465a10bf2`
> ### `x86_64-linux`
> ❌ 1 package failed to build:
> 
>     * python314Packages.ortools (python314Packages.ortools.python)
> 
> 
> ✅ 5 packages built:

Can we merge anyway, @GaetanLepage? Python 3.14 is not supposed to work for these versions.
