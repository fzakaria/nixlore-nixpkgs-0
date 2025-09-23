From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: extractpdfmark
Date: Tue, 23 Sep 2025 16:34:05 +0000
Message-ID: <445437.c3324774701@nixpkgs.nixlore.dev>
In-Reply-To: <445437@nixpkgs.nixlore.dev>
References: <445437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445437#issuecomment-3324774701
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ### Link to Hydra build job
> > https://hydra.nixos.org/job/nixos/gcc-7/lilypond-unstable.x86_64-darwin
> 
> Wrong jobset. You're looking for https://hydra.nixos.org/job/nixpkgs/trunk/lilypond.x86_64-darwin.
> 
> And as the gray X indicates, the failure is in a dependent (`extractpdfmark`) so that's the actual package to report against. (Your logs indicate the same.)
> 
> pinging [@samueltardieu](https://github.com/samueltardieu) as maintainer

Thanks, I just updated the issue description and title.
