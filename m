From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Sat, 30 May 2026 15:39:13 +0000
Message-ID: <525997.c4583287332@nixpkgs.nixlore.dev>
In-Reply-To: <525997@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#issuecomment-4583287332
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This packages does not seem to meet nixpkgs requirements :
- It seems too much of a niche at the moment. (About a week old, 8 stars).


I recommend you just instruct people to use your default.nix (which you already have in your repo) (or create a flake.nix which might be easier to use) and, if the package gains sufficient traction, consider making a new PR
See https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package
