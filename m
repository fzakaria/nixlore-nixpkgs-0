From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI labelling and branch for PRs that rebuild all NixOS tests
Date: Thu, 04 Sep 2025 16:20:51 +0000
Message-ID: <437208.c3254499121@nixpkgs.nixlore.dev>
In-Reply-To: <437208@nixpkgs.nixlore.dev>
References: <437208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437208#issuecomment-3254499121
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `kernel-updates` is not a good name either IMHO because it undercommunicates _what_ is supposed to go into it.

The big majority of branch names\* say nothing about what these branches contain, but something about their primary characteristics.

`kernel-updates` in that way does not mean "this only contains kernel-updates", but it means "this is *driven* by kernel-updates".

\* ofc considering development branches in the nixpkgs repo, not feature branches of contributors.
