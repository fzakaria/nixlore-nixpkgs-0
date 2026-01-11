From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlTestHook: explicitly set encoding to UTF8
Date: Sun, 11 Jan 2026 20:32:32 +0000
Message-ID: <479043.c3735722213@nixpkgs.nixlore.dev>
In-Reply-To: <479043@nixpkgs.nixlore.dev>
References: <479043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479043#issuecomment-3735722213
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I tried building those packages again without nixpkgs-review:

- harlequin: builds fine
- newelle: builds fine
- oterm (dependency build failure: fastmcp, due to some versioning issue in pyproject.toml): dependency fail
- jadx: builds fine
- apkleaks: builds fine

Maybe the system load was too high for some builds, causing tests to time out and such. But kind of hard to tell.
