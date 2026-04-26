From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runzip: fix Darwin build by setting `CFLAGS=-std=gnu17`
Date: Sun, 26 Apr 2026 01:11:06 +0000
Message-ID: <512937.r4176389065@nixpkgs.nixlore.dev>
In-Reply-To: <512937@nixpkgs.nixlore.dev>
References: <512937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512937#pullrequestreview-4176389065
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The root cause is a very old vendorized libzip. This PR is fine, but it's not fine that we carry the package without marking it as insecure because this old libzip has a lot of CVEs against it.

I sent https://github.com/NixOS/nixpkgs/pull/513544 to mark the package as insecure on master branch.

Reviewed-by: booxter <booxter@users.noreply.github.com>
