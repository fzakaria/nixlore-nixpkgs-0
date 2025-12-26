From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] versionCheckHook: use current coreutils env
Date: Fri, 26 Dec 2025 21:34:46 +0000
Message-ID: <474203.c3693390187@nixpkgs.nixlore.dev>
In-Reply-To: <474203@nixpkgs.nixlore.dev>
References: <474203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474203#issuecomment-3693390187
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only example I'm aware of is that, in #474210, versionCheckHook fails for `less` while building `gzip.passthru.tests`. (You can also see the ofborg logs on that PR.) versionCheckHook succeeds when building `gzip.passthru.tests` if I cherry-pick this PR's commit to #474210's branch.
