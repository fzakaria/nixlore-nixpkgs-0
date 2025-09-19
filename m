From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: add coqWithPackages/coqWithPackages' functions
Date: Fri, 19 Sep 2025 21:23:15 +0000
Message-ID: <444257.c3313865737@nixpkgs.nixlore.dev>
In-Reply-To: <444257@nixpkgs.nixlore.dev>
References: <444257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444257#issuecomment-3313865737
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review!

> In general the practice has been to have this a function upon the executable package itself, not the package set.

That would have been my first choice, but if you look at how `coq` and `coqPackages` are [constructed](https://github.com/NixOS/nixpkgs/blob/b973fc88a5792046adecc067e2e9f987656b5aee/pkgs/top-level/coq-packages.nix#L306-L341), the former is defined first and then the latter is constructed from it. I'd have to restructure things a bit here and I didn't want to do that without the blessing of the Coq team. But if that sounds good then I can go for it.
