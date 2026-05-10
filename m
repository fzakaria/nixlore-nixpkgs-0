From: "somasis" <somasis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets-filetote: 1.3.5 -> 1.3.6, migrate to uv-build
Date: Sun, 10 May 2026 23:32:20 +0000
Message-ID: <481370.c4416629485@nixpkgs.nixlore.dev>
In-Reply-To: <481370@nixpkgs.nixlore.dev>
References: <481370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481370#issuecomment-4416629485
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it fails to build even with pytestFlags being used, due to this bug <https://github.com/gtronset/beets-filetote/issues/293>. Fixed by [this PR](https://github.com/gtronset/beets-filetote/pull/287) (which has not yet been merged).
