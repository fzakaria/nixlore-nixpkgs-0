From: "an1nf" <an1nf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deluge: fix certificate generation with PyOpenSSL 26
Date: Sun, 02 Aug 2026 21:49:20 +0000
Message-ID: <548035.r4839787216@nixpkgs.nixlore.dev>
In-Reply-To: <548035@nixpkgs.nixlore.dev>
References: <548035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548035#pullrequestreview-4839787216
X-GitHub-Login: an1nf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. The preexisting setuptools/pkg_resources error you mentioned should be gone now that #546761 is merged, might be worth a rebase to confirm

Reviewed-by: an1nf <an1nf@users.noreply.github.com>
