From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows: checkout pinned nixpkgs explicitly
Date: Mon, 11 Aug 2025 16:00:13 +0000
Message-ID: <432516.c3175562032@nixpkgs.nixlore.dev>
In-Reply-To: <432516@nixpkgs.nixlore.dev>
References: <432516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432516#issuecomment-3175562032
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased after merge conflicts from #432842. Added a commit to bump `actions/checkout` in `.github/actions/get-merge-commit` as well, it seems like Dependabot can't do that.

We should think about switching to Renovate, if we can't make Dependabot do this properly.
