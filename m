From: "STRUCTiX" <STRUCTiX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mhabit: fix missing libicui18n.so from native_natural_sort
Date: Mon, 26 Oct 2026 19:00:22 +0000
Message-ID: <558471.r5657091267@nixpkgs.nixlore.dev>
In-Reply-To: <558471@nixpkgs.nixlore.dev>
References: <558471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558471#pullrequestreview-5657091267
X-GitHub-Login: STRUCTiX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for fixing this!

Just some details: could you rename the commit message to something like `dart.native_natural_sort: init`? The PR adds a builder that every Flutter app which uses this package picks up, not only mhabit. That matches the commit messages of other builders (4349f1b9a90c3f37f46f27494bec4f2988b24c6e or f65562809dc0e9dee74d45404a0317b359f5213c).
