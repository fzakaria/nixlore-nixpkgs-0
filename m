From: "edoars" <edoars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pplpy: fix build
Date: Sat, 17 Oct 2026 15:03:32 +0000
Message-ID: <575291.c6235454502@nixpkgs.nixlore.dev>
In-Reply-To: <575291@nixpkgs.nixlore.dev>
References: <575291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575291#issuecomment-6235454502
X-GitHub-Login: edoars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested with `nixpkgs-review` and both `pplpy` variants build. However, `sage` still fails for an unrelated reason due to Cython 3.3.0.
