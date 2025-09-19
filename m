From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsUnfree: init
Date: Fri, 19 Sep 2025 15:57:17 +0000
Message-ID: <435082.c3312743811@nixpkgs.nixlore.dev>
In-Reply-To: <435082@nixpkgs.nixlore.dev>
References: <435082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435082#issuecomment-3312743811
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see something like moving them so that they are grouped somewhere. aliases.pkgsCuda, or withConfig.allowUnfree.terraform. Right now the top-level has several categories of things, packages, package sets, libs, "config modifiers", functions, and so on. I can see there being an effort to group this stuff by type or function. Flakes might have a part to play here. 

These would all be interesting to address across all of Nixpkgs as an architectural project. But in the meantime, I think it would greatly help UX to include pkgsUnfree. In most cases people will have to type it and it will be made explicit somewhere that they are opting in. Eg: `environment.systemPackages = [ curl pkgsUnfree.terraform ];`
