From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: fix build with extra tree-sitter grammars overrides
Date: Mon, 23 Feb 2026 22:43:50 +0000
Message-ID: <493346.c3947756958@nixpkgs.nixlore.dev>
In-Reply-To: <493346@nixpkgs.nixlore.dev>
References: <493346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493346#issuecomment-3947756958
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trofi This is my first time opening a PR to `staging`, it makes sense because the issue is not present in `master` at the moment, right?

Yup. `staging` sounds correct.

> Am I supposed to run `nixpkgs-review`?

If the rebuild count is reasonable `nixpkgs-review` should just work. But you might have to build through a bunch of base dependencies (like `rust` and `clang` if you are unlucky and they are not bout for `staging` yet).
