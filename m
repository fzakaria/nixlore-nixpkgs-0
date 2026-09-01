From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2026.6 -> 1.2026.7
Date: Tue, 01 Sep 2026 17:51:43 +0000
Message-ID: <558453.r5081277709@nixpkgs.nixlore.dev>
In-Reply-To: <558453@nixpkgs.nixlore.dev>
References: <558453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558453#pullrequestreview-5081277709
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> ❌ 2 packages failed to build:
>
> *   python313Packages.mkdocs-build-plantuml
> *   python314Packages.mkdocs-build-plantuml

Already fails on the master branch.

And `nix-build -A plantuml-c4.tests` pass.

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
