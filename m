From: "Michal-Atlas" <Michal-Atlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubo: 0.36.0 -> 0.38.1
Date: Fri, 03 Oct 2025 18:38:43 +0000
Message-ID: <444264.c3366819767@nixpkgs.nixlore.dev>
In-Reply-To: <444264@nixpkgs.nixlore.dev>
References: <444264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444264#issuecomment-3366819767
X-GitHub-Login: Michal-Atlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[v0.37.0](https://github.com/ipfs/kubo/releases/tag/v0.37.0) migrated from repo v16 to repo v17, so `passthru.tests.repoVersion` which looks at `passthru.repoVersion` failed.
So just incrementing the value should fix the test.

However since kubo has the migrations built-in from this version onward (deprecating kubo-migrator?), perhaps the test itself is obsolete?
