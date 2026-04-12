From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: add enableRecommendedAlgorithms option
Date: Sun, 12 Apr 2026 21:24:59 +0000
Message-ID: <471330.c4232776585@nixpkgs.nixlore.dev>
In-Reply-To: <471330@nixpkgs.nixlore.dev>
References: <471330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471330#issuecomment-4232776585
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am getting a reproducible failure:
> 
> `nix-build -A openssh.tests.nixosTest`

nixosTests.openssh (and various other tests that rely on networking) are failing on master, which is why this PR's tests are failing. Tracked in https://github.com/NixOS/nixpkgs/issues/509254. I will rebase on the fix https://github.com/NixOS/nixpkgs/pull/509378 when it's merged.
