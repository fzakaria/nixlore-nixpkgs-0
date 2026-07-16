From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: unify and fix packages using R CMD config --ldflags
Date: Thu, 16 Jul 2026 00:24:15 +0000
Message-ID: <542307.c4986641552@nixpkgs.nixlore.dev>
In-Reply-To: <542307@nixpkgs.nixlore.dev>
References: <542307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542307#issuecomment-4986641552
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think R itself propagates it in any way, libtiff propagating libdeflate just triggered the R build's libdeflate detection logic.

Maybe we should put all the necessary -L flags into the same place where the many -l flags are, (just like with pcre2, which is already present via -L)
