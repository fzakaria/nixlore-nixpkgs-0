From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI/eval: include packages ignored by hydra
Date: Mon, 08 Sep 2025 14:09:34 +0000
Message-ID: <441210.c3266523027@nixpkgs.nixlore.dev>
In-Reply-To: <441210@nixpkgs.nixlore.dev>
References: <441210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441210#issuecomment-3266523027
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently Eval uses `release.nix` to get to the packages it should go through. We either need to rewrite Eval - or `release.nix`. No small feat to get this right, I think.

But yes, it would be much better to get other numbers as well.
