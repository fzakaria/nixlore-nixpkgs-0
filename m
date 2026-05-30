From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixpeek: init at 0.1.0
Date: Sat, 30 May 2026 13:14:22 +0000
Message-ID: <525885.r4395410671@nixpkgs.nixlore.dev>
In-Reply-To: <525885@nixpkgs.nixlore.dev>
References: <525885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525885#pullrequestreview-4395410671
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This packages does not meet nixpkgs requirements :
* The package seems unused (except probably by you, the developper)
* The package is too new (less than a day) and we can't know if it will be maintained in the long term.

I recommend you just instruct people to use your flake.nix (which you already have in your repo) and, if the package gains sufficient traction, consider making a new PR
See https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package
