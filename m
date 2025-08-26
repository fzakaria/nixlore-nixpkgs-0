From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: git-branchless (Rust)
Date: Tue, 26 Aug 2025 14:05:37 +0000
Message-ID: <437051.c3224321101@nixpkgs.nixlore.dev>
In-Reply-To: <437051@nixpkgs.nixlore.dev>
References: <437051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437051#issuecomment-3224321101
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah this seems to be an upstream^2 bug (^2 because the issue originates from a third party crate the git-branchless itself depends on). I have no idea how this can be fixed downstream by us other than using an older rust compiler - which cannot be easily achieved since Nixpkgs only provide the latest stable rustc.

I will see if there is any workaround since I myself heavily depend on git-branchless.
