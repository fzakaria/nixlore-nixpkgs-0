From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Unclear how to build dockerTools examples
Date: Fri, 19 Dec 2025 07:19:39 +0000
Message-ID: <472059.c3673897272@nixpkgs.nixlore.dev>
In-Reply-To: <472059@nixpkgs.nixlore.dev>
References: <472059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472059#issuecomment-3673897272
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I unterstand your frustration but its typical for nix code examples to include dependencies that are out of nixpkgs only through the parameter list
> 
> How about documenting how these examples are supposed to be built, then??
> 
> I get that it's typical for various aspects around Nix/NixOS to be akin to arcane knowledge that is accessible only to the initiated, rather than being clearly documented. However, this is a sad state of affairs that should be fixed (eventually), rather than used as an excuse for keeping the bad status quo.

This might be true for multiple things in the Nix documentation but explaining the parameter list every single time is not feasible, and managing this in some form of initiation makes more sense in my personal opinion.

I actually found a bug in your situation. The link from your error message `https://nixos.org/manual/nix/stable/language/constructs.html#functions` does not work. But this would need to be fixed in https://github.com/NixOS/nix
