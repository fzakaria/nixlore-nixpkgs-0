From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlshd: add modular service and test
Date: Mon, 13 Apr 2026 01:31:13 +0000
Message-ID: <508462.c4233245198@nixpkgs.nixlore.dev>
In-Reply-To: <508462@nixpkgs.nixlore.dev>
References: <508462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508462#issuecomment-4233245198
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixosTests.nfs4 (and various other tests that rely on networking) are failing on master, which is why this PR's tests are failing. Tracked in #509254. I will rebase on the fix #509378 when it's merged.

https://github.com/NixOS/nixpkgs/pull/509378 is now in master. I've rebased this PR, and its testing is now passing.
