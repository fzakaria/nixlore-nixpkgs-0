From: "lonnywong" <lonnywong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trzsz-ssh: 0.1.27 -> 0.1.28
Date: Sun, 29 Nov 2026 15:51:13 +0000
Message-ID: <594925.c7258419476@nixpkgs.nixlore.dev>
In-Reply-To: <594925@nixpkgs.nixlore.dev>
References: <594925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594925#issuecomment-7258419476
X-GitHub-Login: lonnywong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@EpicEric 

I’ve added `__darwinAllowLocalNetworking = true` to the package definition to allow the tests to bind to localhost on Darwin.

Could you rerun `nixpkgs-review` against the latest commit? Thanks!
