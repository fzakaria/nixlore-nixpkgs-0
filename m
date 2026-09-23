From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/bot: label PRs for unmaintained packages
Date: Wed, 23 Sep 2026 21:15:13 +0000
Message-ID: <565394.c5803050392@nixpkgs.nixlore.dev>
In-Reply-To: <565394@nixpkgs.nixlore.dev>
References: <565394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565394#issuecomment-5803050392
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps not, but I was hesitant to tinker with an existing label and any workflows or bookmarked queries that rely on it. There are differences in both directions between the two labels. `9.needs: reviewer` will disappear as soon as a review is requested, which is not a condition that interests me personally when looking for PRs to review. And conversely, `9.needs: reviewer` is added in cases like [this one](https://github.com/NixOS/nixpkgs/pull/566263), for reasons I don't actually understand.

But maybe these are just issues with `9.needs: reviewer` that should be fixed.
