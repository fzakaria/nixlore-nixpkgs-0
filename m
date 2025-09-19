From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsUnfree: init
Date: Fri, 19 Sep 2025 16:18:31 +0000
Message-ID: <435082.c3312825980@nixpkgs.nixlore.dev>
In-Reply-To: <435082@nixpkgs.nixlore.dev>
References: <435082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435082#issuecomment-3312825980
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it will be made explicit somewhere that they are opting in

Unless pkgs.foo, unaware of conventions, consumes pkgsUnfree.bar as a dependency.

> greatly help the UX

The Flakes UX. The current Nix UX in Nixpkgs is fairly good in comparison, despite the lack of decent CLI tools. I'm not exactly opposed to handling the rough edges for flakes too (or at least, "maintainer hat" on, I ought not be), but I'd strongly prefer that we find a path where each step makes sense regardless of flakes.

I'm going to take some time to reflect whether I'm being irrational, and rejoin the discussion.

On 19 September 2025 15:57:39 UTC, tomberek ***@***.***> wrote:
>tomberek left a comment (NixOS/nixpkgs#435082)
>
>I can see something like moving them so that they are grouped somewhere. aliases.pkgsCuda, or withConfig.allowUnfree.terraform. Right now the top-level has several categories of things, packages, package sets, libs, "config modifiers", functions, and so on. I can see there being an effort to group this stuff by type or function. Flakes might have a part to play here. 
>
>These would all be interesting to address across all of Nixpkgs as an architectural project. But in the meantime, I think it would greatly help UX to include pkgsUnfree. In most cases people will have to type it and it will be made explicit somewhere that they are opting in. Eg: `environment.systemPackages = [ curl pkgsUnfree.terraform ];`
>
