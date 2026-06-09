From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.binaryornot: migrate to pyproject
Date: Tue, 09 Jun 2026 21:22:30 +0000
Message-ID: <528735.c4664176539@nixpkgs.nixlore.dev>
In-Reply-To: <528735@nixpkgs.nixlore.dev>
References: <528735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528735#issuecomment-4664176539
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If possible you may want to tune max jobs and threads per job in nixpkgs-review-gha to avoid false negatives. I generally reserve 4 cores and 8GB RAM per job on my builders
