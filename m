From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Unclear how to build dockerTools examples
Date: Thu, 18 Dec 2025 18:07:24 +0000
Message-ID: <472059.c3671487187@nixpkgs.nixlore.dev>
In-Reply-To: <472059@nixpkgs.nixlore.dev>
References: <472059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472059#issuecomment-3671487187
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If you use `callPackage` it would work, but building them directly would not work as you need an instance of `pkgs`.
> 
> Well, that's the problem! Examples don't work "as is".

I unterstand your frustration but its typical for nix code examples to include dependencies that are out of nixpkgs only through the parameter list
