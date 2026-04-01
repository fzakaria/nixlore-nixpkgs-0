From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfsTools: fix build on darwin
Date: Wed, 01 Apr 2026 12:29:47 +0000
Message-ID: <502919.c4169761018@nixpkgs.nixlore.dev>
In-Reply-To: <502919@nixpkgs.nixlore.dev>
References: <502919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502919#issuecomment-4169761018
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The two PRs do get a different hash for the patch but maybe that’s due to the ?full_index=1 difference?

Right: that was in my version of the PR (I should've noticed this one, sorry! Don't know how I managed not to...) because https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches told me to. Different format for the commit hash (so different hash for the patch itself), same "actual" patch.
