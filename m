From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: 0-unstable-2025-08-04 -> 0-unstable-2025-08-11
Date: Thu, 14 Aug 2025 18:49:00 +0000
Message-ID: <432918.c3189528614@nixpkgs.nixlore.dev>
In-Reply-To: <432918@nixpkgs.nixlore.dev>
References: <432918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432918#issuecomment-3189528614
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ```
> > $ /nix/store/m0h455vw3rsijzlj55rk8lbgd76nj8ih-ladybird-0-unstable-2025-08-11/bin/Ladybird 
> > Cannot mix incompatible Qt library (6.9.0) with this library (6.9.1)
> > Aborted                    (core dumped) /nix/store/m0h455vw3rsijzlj55rk8lbgd76nj8ih-ladybird-0-unstable-2025-08-11/bin/Ladybird
> > ```
> 
> Do you have `programs.ladybird.enable = true;`?

Ah, it does not run alone?
