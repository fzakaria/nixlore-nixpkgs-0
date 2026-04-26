From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPnpmDeps: don't fail on empty lockfile
Date: Sun, 26 Apr 2026 17:22:27 +0000
Message-ID: <513736.r4177210523@nixpkgs.nixlore.dev>
In-Reply-To: <513736@nixpkgs.nixlore.dev>
References: <513736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513736#pullrequestreview-4177210523
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes LGTM. Due to this fixing a build failure, I think we can safely assume that this won't break any existing hashes.

I'd say this is good to merge even without a test at the moment, but if you want to add one based on my previous comment, I am happy to re-review then :D

Reviewed-by: Scrumplex <Scrumplex@users.noreply.github.com>
