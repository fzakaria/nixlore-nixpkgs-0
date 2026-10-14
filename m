From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: run pre/post hooks automatically
Date: Wed, 14 Oct 2026 13:38:47 +0000
Message-ID: <570194.c6169690855@nixpkgs.nixlore.dev>
In-Reply-To: <570194@nixpkgs.nixlore.dev>
References: <570194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570194#issuecomment-6169690855
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to make sure - doing runHook "twice" (once automatically, once manually) doesn't run the hook twice?

[That seems correct.](https://github.com/NixOS/nixpkgs/pull/570194/changes#diff-7c7ca80928136cfc73a02d5b28350bd900e331d6d304857053ffc9f7beaad576R199-R216)
