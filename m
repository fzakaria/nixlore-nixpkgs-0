From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: 6.9.4 -> 7.1.1
Date: Sun, 14 Sep 2025 18:39:11 +0000
Message-ID: <442949.c3289769276@nixpkgs.nixlore.dev>
In-Reply-To: <442949@nixpkgs.nixlore.dev>
References: <442949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442949#issuecomment-3289769276
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's interesting that setuptools_scm worked on my machine but failed in CI. Am I not passing a flag that I should have?

```nix-build -A mercurial```
