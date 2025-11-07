From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Fri, 07 Nov 2025 19:33:44 +0000
Message-ID: <459543.c3504516739@nixpkgs.nixlore.dev>
In-Reply-To: <459543@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#issuecomment-3504516739
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This kinda feels like the inverse of moving to by-name, right? Classifying something is arbitrary and we just moved away from categorizing stuff, only to move back to it in the form of `meta.type`. This feels like a mistake to me.

I don't see how that's so. by-name is a product of organization of nixpkgs. `meta.type` is an indication of what kind of package you're looking at. This is a big problem for SBOMs because you need to know what kind of package everything is. If it's in `by-name`, we just know it's a package. However, you have libraries and not every library has `lib` in the name. Even the `pkgs/*` categories is not an indication of what a package is. Like LLVM for example, it has a lot of different kinds of packages.
