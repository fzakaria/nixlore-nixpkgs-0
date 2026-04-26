From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPnpmDeps: don't fail on empty lockfile
Date: Sun, 26 Apr 2026 18:26:15 +0000
Message-ID: <513736.c4322697683@nixpkgs.nixlore.dev>
In-Reply-To: <513736@nixpkgs.nixlore.dev>
References: <513736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513736#issuecomment-4322697683
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ta - that was enough to pattern off, and now there is a test: validated that it fails with the previous code, and that it's fixed by the PR.
