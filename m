From: "thrix" <thrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolhive: 0.29.1 -> 0.34.0
Date: Thu, 16 Jul 2026 10:20:29 +0000
Message-ID: <531427.c4990742486@nixpkgs.nixlore.dev>
In-Reply-To: <531427@nixpkgs.nixlore.dev>
References: <531427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531427#issuecomment-4990742486
X-GitHub-Login: thrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The src hash and vendorHash in the diff are correct (a wrong hash would have failed the fetch/vendor step).
- toolhive 0.29.1 → 0.34.0 compiles with the pinned subPackages, and passthru.tests (the thv version check) passed as part of the build.
