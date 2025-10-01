From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: packages precompile even after build stage when using `withPackages`
Date: Wed, 01 Oct 2025 00:15:44 +0000
Message-ID: <445298.c3354202782@nixpkgs.nixlore.dev>
In-Reply-To: <445298@nixpkgs.nixlore.dev>
References: <445298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445298#issuecomment-3354202782
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this is actually a good idea, but do you want to try the fix on this branch?

https://github.com/codedownio/nixpkgs/tree/julia-withpackages-force-rpath

This will use RPATH instead of RUNPATH to force it to use the expected libs. Using RPATH is not recommended anymore, but this might be a case where it's appropriate.
