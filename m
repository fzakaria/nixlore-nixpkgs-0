From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb_202{1,2}: add patch to fix powerpc-linux build
Date: Sat, 13 Sep 2025 05:28:15 +0000
Message-ID: <441832.c3287608729@nixpkgs.nixlore.dev>
In-Reply-To: <441832@nixpkgs.nixlore.dev>
References: <441832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441832#issuecomment-3287608729
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, commits from unmerged PRs aren’t stable. We should vendor them in‐tree rather than using `fetchpatch`. https://github.com/NixOS/nixpkgs/pull/442554 fixes this in passing.
