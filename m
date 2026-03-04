From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Update/octave packages
Date: Wed, 04 Mar 2026 15:13:58 +0000
Message-ID: <495985.c3998183086@nixpkgs.nixlore.dev>
In-Reply-To: <495985@nixpkgs.nixlore.dev>
References: <495985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495985#issuecomment-3998183086
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar, that `libgsl.so` thing is because the gsl package now requires libgsl.so at runtime too (runtime being when octave is loading in the gsl package at the `withPackages` step). Previously, it looks like gsl only required `libgsl.so` at compilation time.

I have #496585 ready to go that fixes this.
