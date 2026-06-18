From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] datalab: init at 1.2.1
Date: Thu, 18 Jun 2026 15:28:54 +0000
Message-ID: <532949.c4743534968@nixpkgs.nixlore.dev>
In-Reply-To: <532949@nixpkgs.nixlore.dev>
References: <532949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532949#issuecomment-4743534968
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `aarch64-darwin` (sandbox = relaxed)
> ❌ 4 packages failed to build:
> 
>     * datalab (python313Packages.datalab-platform)
> 
>     * datalab.dist (python313Packages.datalab-platform.dist)
> 
>     * python313Packages.sigima
> 
>     * python313Packages.sigima.dist

`sigima` (and therefore `datalab`) fails on `aarch64-darwin` because of a [dependency failure](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/27768084780/job/82160271196#step:6:12646) (`qtwebengine`).
