From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonplus: 0.5.8 -> 0.5.9
Date: Mon, 14 Jul 2025 14:45:26 +0000
Message-ID: <425112.c3069879451@nixpkgs.nixlore.dev>
In-Reply-To: <425112@nixpkgs.nixlore.dev>
References: <425112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425112#issuecomment-3069879451
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested. This would work in principle:
> 
> ```
>     tests.version = testers.testVersion {
>       package = finalAttrs.finalPackage;
>     };
> ```
> 
> But:
> 
> ```
> protonplus --version returned a non-zero exit code.
> Unknown option --version
> ```
> 
> meh...

I don't have any Vala experience unfortunately, otherwise I'd be happy to open an upstream PR for a version parameter.
