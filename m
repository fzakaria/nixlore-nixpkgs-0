From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python314Packages.checksumdir
Date: Mon, 27 Jul 2026 13:56:53 +0000
Message-ID: <546110.c5092255805@nixpkgs.nixlore.dev>
In-Reply-To: <546110@nixpkgs.nixlore.dev>
References: <546110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546110#issuecomment-5092255805
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version is specified in the `tool.poetry` section. Removing that one line or building with poetry-core rather than setuptools should fix this.
