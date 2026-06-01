From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.triton: hardcode CC for runtime JIT compilation
Date: Mon, 01 Jun 2026 15:46:54 +0000
Message-ID: <526003.c4594196680@nixpkgs.nixlore.dev>
In-Reply-To: <526003@nixpkgs.nixlore.dev>
References: <526003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526003#issuecomment-4594196680
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maaaaaaaaaaaan GitHub lost the Email reply again...

> This probably came before though I'm not completely sure...
> 
> I don't care much at this point, but be mindful that this change:
> 
> 1 Means this GCC is forced into the closure even if the user wants to use a different toolchain at runtime
> 2 You only remove it from to closure by rebuilding everything
> 3 As is, this is linking the build platform's compiler instead of host platform's compiler, which is understandable since the buildPackages (EDIT: `targetPackages`) incantation is ugly and scary
