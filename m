From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aspy-refactor-imports: deduplicate package
Date: Fri, 22 May 2026 11:21:53 +0000
Message-ID: <522958.r4344971782@nixpkgs.nixlore.dev>
In-Reply-To: <522958@nixpkgs.nixlore.dev>
References: <522958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522958#pullrequestreview-4344971782
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Silently "redirecting" to classify-imports is probably not a good idea since classify-imports is technically a different package on PyPI with a different set of versions (≥4). This would preserve the illusion that the old package still exists with a version ≥4.

I'd just drop and suggest users to use classify-imports instead (in the throw message). aspy-refactor-imports has been broken on all platforms for a few months anyway, so we could still get this in before branch-off.
