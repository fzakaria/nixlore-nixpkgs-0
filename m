From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python314Packages.django-valkey: fix python version conditions in optional dependencies, cleanup; python314Packages.django-vcache: 1.0.0 -> 2.1.1; python314Packages.django-vtasks: 1.0.3 -> 2.1.1
Date: Sat, 23 May 2026 11:52:52 +0000
Message-ID: <522067.r4350583604@nixpkgs.nixlore.dev>
In-Reply-To: <522067@nixpkgs.nixlore.dev>
References: <522067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522067#pullrequestreview-4350583604
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

changelog: https://gitlab.com/glitchtip/django-vtasks/-/blob/v2.1.1/CHANGELOG.md
diff: https://gitlab.com/glitchtip/django-vtasks/-/compare/v1.0.3...v2.1.1
changelog: https://gitlab.com/glitchtip/django-vcache/-/blob/v2.1.1/CHANGELOG.md
diff: https://gitlab.com/glitchtip/django-vcache/-/compare/v1.0.0...v2.1.1

The changelog / diff in your commit messages aren't valid. Doesn't really matter though.
Changes LGTM, though there are some breaking changes with `django-vcache` that might need to wait for the branch-off. Thanks for taking care of the update & fixes!

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
