From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.setuptools-git: hardcode path to git executable
Date: Mon, 21 Jul 2025 19:49:33 +0000
Message-ID: <427223.c3098292647@nixpkgs.nixlore.dev>
In-Reply-To: <427223@nixpkgs.nixlore.dev>
References: <427223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427223#issuecomment-3098292647
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder whether we need `setuptools-git` at all anymore.

I checked every package that still depends on setuptools-git after this PR. They all specify it in their `setup_requires`.
