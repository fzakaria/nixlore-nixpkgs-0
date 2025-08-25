From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.sentence-transformers: disable hanging tests on darwin
Date: Mon, 25 Aug 2025 17:17:28 +0000
Message-ID: <436357.c3221095952@nixpkgs.nixlore.dev>
In-Reply-To: <436357@nixpkgs.nixlore.dev>
References: <436357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436357#issuecomment-3221095952
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that these are the same tests that were previously disabled on all darwin platforms: [1461cd1](https://github.com/NixOS/nixpkgs/commit/1461cd184c35f84a0e8c165ccb9950d7f2bf5027) but no longer are. @sarahec FYI

Not quite. `test_sparse_tensor` was disabled due to an issue between pytorch and FAISS.
