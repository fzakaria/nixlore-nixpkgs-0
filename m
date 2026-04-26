From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPnpmDeps: don't fail on empty lockfile
Date: Sun, 26 Apr 2026 16:45:50 +0000
Message-ID: <513736.c4322510796@nixpkgs.nixlore.dev>
In-Reply-To: <513736@nixpkgs.nixlore.dev>
References: <513736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513736#issuecomment-4322510796
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I should note that this does _not_ bite people with fetcherVersion = 1, only 2 or 3, hence it has an unfortunate interaction with #513215: without fixing this, people will be being nagged about a deprecation, but may not have a simple way to bump the fetcher version and squelch it.
