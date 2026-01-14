From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] shaka-packager: fix GCC15 build
Date: Wed, 14 Jan 2026 14:20:27 +0000
Message-ID: <479894.r3660992333@nixpkgs.nixlore.dev>
In-Reply-To: <479894@nixpkgs.nixlore.dev>
References: <479894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479894#pullrequestreview-3660992333
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was wondering how much backporting this makes sense as we don't use GCC 15 on 25.11, but considering we probably will backport the next update of shaka-packager (as it follows semver), where the update PR would remove the patch again, it makes sense to backport this so the next backport can apply cleanly.

Reviewed-by: niklaskorz <niklaskorz@users.noreply.github.com>
