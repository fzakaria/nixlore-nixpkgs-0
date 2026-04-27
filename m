From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmix: ensure build info pointing to dev outputs is removed
Date: Mon, 27 Apr 2026 13:12:10 +0000
Message-ID: <512074.c4327241133@nixpkgs.nixlore.dev>
In-Reply-To: <512074@nixpkgs.nixlore.dev>
References: <512074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512074#issuecomment-4327241133
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @markuskowa diff looks great to me, and tests have all succeeded besides `nixosTests.slurm` on `aarch64-linux`:
> 
> https://logs.ofborg.org/?key=nixos/nixpkgs.512074&attempt_id=6659e367-d0f3-444d-8ece-38d61dfac435


I am not sure what causes the test failure on `aarch64-linux` (it does not look like pmix is causing it).

I rebased the branch onto a newer master to see what happens.
