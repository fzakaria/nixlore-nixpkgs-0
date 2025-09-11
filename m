From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimPlugins.fzf-lua
Date: Thu, 11 Sep 2025 10:20:40 +0000
Message-ID: <437688.c3279755033@nixpkgs.nixlore.dev>
In-Reply-To: <437688@nixpkgs.nixlore.dev>
References: <437688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437688#issuecomment-3279755033
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i am not using a custom version, hydra just hasn’t built fzf-lua yet

In that case, you can wait for the hydra build, pin a version of nixpkgs that has a hydra build, or override the derivation to disable checks. 
We typically check builds on various platforms using nixpkgs-review before merging update PRs.
