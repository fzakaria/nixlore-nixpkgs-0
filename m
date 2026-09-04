From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codediff-nvim: 2.67.0 -> 4.0.5
Date: Fri, 04 Sep 2026 06:47:14 +0000
Message-ID: <559660.c5536813580@nixpkgs.nixlore.dev>
In-Reply-To: <559660@nixpkgs.nixlore.dev>
References: <559660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559660#issuecomment-5536813580
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a major version bump. From the [PR that introduced this](https://github.com/esmuellert/codediff.nvim/pull/538):

> automatically downloads a second native artifact from the codediff release repository;

I'm not sure if this was introduced in an earlier version (the PR I linked only bumps the version).
Someone who uses codediff-nvim should probably check if this breaks it at runtime.
