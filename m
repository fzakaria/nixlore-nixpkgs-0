From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python314Packages.verilogae
Date: Sun, 02 Aug 2026 23:55:58 +0000
Message-ID: <547634.c5160958494@nixpkgs.nixlore.dev>
In-Reply-To: <547634@nixpkgs.nixlore.dev>
References: <547634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547634#issuecomment-5160958494
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix in #548618. The remaining python314Packages.dmt-core failure comes from scikit-rf, which fails its own tests on Python 3.14. That one is for the NGI team (ngi-nix/projects#47).
