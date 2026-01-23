From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.lm-eval: 0.4.9.1 -> 0.4.9.2; python3Packages.mlx: 0.30.1 -> 0.30.3; python3Packages.mlx-lm: 0.30.2 -> 0.30.4
Date: Fri, 23 Jan 2026 00:44:41 +0000
Message-ID: <482847.rc2719172124@nixpkgs.nixlore.dev>
In-Reply-To: <482847.patch.f45de3ae002e@nixpkgs.nixlore.dev>
References: <482847@nixpkgs.nixlore.dev> <482847.patch.f45de3ae002e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482847#discussion_r2719172124
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lm-eval/default.nix b/pkgs/development/python-modules/lm-eval/default.nix

You could define a new optional-dependencies entry for `discrim_eval` that was added in this version to include `statsmodels` package.
