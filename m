From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.numpy: SIGILL without SSE4.2
Date: Mon, 09 Mar 2026 08:43:48 +0000
Message-ID: <496822.c4022098342@nixpkgs.nixlore.dev>
In-Reply-To: <496822@nixpkgs.nixlore.dev>
References: <496822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496822#issuecomment-4022098342
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you distribute default numpy in NixOS, then the problem is that numpy nowadays assumes SSE4.2, while my machine only has SSE4a.

BTW What happens if you run on your machine:

```
nix build --rebuild nixpkgs#python3.pkgs.numpy
```

? Do you get a different output?

> build it according to the existing CPU features if a certain baseline is not met:
> 
> [numpy.org/devdocs//building/cpu_simd.html](https://numpy.org/devdocs//building/cpu_simd.html)

I'm sorry I'd really like to help you but I'm not familiar with this subject at all to guess what mesonFlags would help you while not degrading anyone else's Numpy performance.
