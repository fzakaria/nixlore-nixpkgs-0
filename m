From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fs: fix build with setuptools 83 and Python 3.14
Date: Mon, 14 Sep 2026 20:33:50 +0000
Message-ID: <562745.r5202617304@nixpkgs.nixlore.dev>
In-Reply-To: <562745@nixpkgs.nixlore.dev>
References: <562745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562745#pullrequestreview-5202617304
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use a single vendored patch instead. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches:

> Patches referencing open pull requests will change when the PR is updated and code forges (such as GitHub) usually garbage collect commits that are no longer reachable due to rebases/amends.
