From: "zweiler1" <zweiler1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add flint lang packages
Date: Tue, 11 Aug 2026 19:18:37 +0000
Message-ID: <530494.c5257747100@nixpkgs.nixlore.dev>
In-Reply-To: <530494@nixpkgs.nixlore.dev>
References: <530494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530494#issuecomment-5257747100
X-GitHub-Login: zweiler1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay this took quite some time, as I was not really progressing on this PR lately. Now both `package.nix` files for both the `flintc` and the `fip-c` package work as intended and compile correctly. I was unable to remove the dependency on building LLVM as part of the package build, unfortunately.

The only thing left to do, as I see it, is to emit the correct commits, since now the compiler is at version `0.4.0` versus the original `0.3.5` commits, I want to end up with three commits:

- `maintainers: add zweiler1`
- `flintc: init at 0.4.0`
- `fip-c: init at 0.4.0`

But I really do not know how to do this as part of this merge. Am I allowed to just re-write the history of my branch? What happens to this merge request if I do that? How do you handle this in general, and what should I do next?

@coolcuber
