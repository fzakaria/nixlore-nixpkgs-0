From: "p0lyw0lf" <p0lyw0lf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sanic: disable failing test on darwin
Date: Tue, 24 Feb 2026 21:20:49 +0000
Message-ID: <479175.r3850596373@nixpkgs.nixlore.dev>
In-Reply-To: <479175@nixpkgs.nixlore.dev>
References: <479175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479175#pullrequestreview-3850596373
X-GitHub-Login: p0lyw0lf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-build -A python3Packages.sanic` works with this change on `aarch64-darwin` (I'm away from my `x86_64-darwin` machine atm, should be fine tho)

Thanks for staying on top of this!

Reviewed-by: p0lyw0lf <p0lyw0lf@users.noreply.github.com>
