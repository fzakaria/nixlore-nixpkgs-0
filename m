From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocqPackages.bignums: propagate findlib
Date: Fri, 06 Nov 2026 10:02:29 +0000
Message-ID: <582830.r5798570633@nixpkgs.nixlore.dev>
In-Reply-To: <582830@nixpkgs.nixlore.dev>
References: <582830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582830#pullrequestreview-5798570633
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

That being said, since Rocq moved to findlib for Rocq libraries themselves, we should probably just add it in propagatedBuildInputs of rocq-core for Rocq >= 9.3 ? (even if not widely used yet, we need sometime for everybody to transition)

Reviewed-by: proux01 <proux01@users.noreply.github.com>
