From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: ensure that fortran .mod files are in dev output
Date: Tue, 31 Mar 2026 09:52:32 +0000
Message-ID: <505003.c4161359604@nixpkgs.nixlore.dev>
In-Reply-To: <505003@nixpkgs.nixlore.dev>
References: <505003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505003#issuecomment-4161359604
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Looks good! I trust you have tested this.
> 
> I did not run the full nixpkgs-review test, but I tested it against a handful of Fortran-based consumers. It did not cause any build failures.

Sounds good for a merge. If other dependent packages haven't been affected by these `.mod` files ending in `$bin` so far, then this should not break them.
