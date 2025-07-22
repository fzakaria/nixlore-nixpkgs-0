From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ci/pinned: update
Date: Tue, 22 Jul 2025 19:55:28 +0000
Message-ID: <427437.c3104647570@nixpkgs.nixlore.dev>
In-Reply-To: <427437@nixpkgs.nixlore.dev>
References: <427437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427437#issuecomment-3104647570
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We're having the Nix formatting team meeting right now, want to join to discuss this?

Sorry, didn't work out.

> We (the Nix Formatting Team) have reviewed the nixfmt related changes, which LGTU.

We'll first have to sort out the Nix 2.3 issue. That was merged significantly earlier, so we also can't move to an earlier pin to get around that. I temporarily commented it out, but just to see CI passing. I don't want to comment it out without a plan to address the underlying issue.

Will work through https://github.com/NixOS/nixpkgs/pull/427460 first.
