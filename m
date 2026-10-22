From: "toothbrush" <toothbrush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] entire: add git-remote-entire helper
Date: Thu, 22 Oct 2026 04:49:58 +0000
Message-ID: <577185.c6332986849@nixpkgs.nixlore.dev>
In-Reply-To: <577185@nixpkgs.nixlore.dev>
References: <577185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577185#issuecomment-6332986849
X-GitHub-Login: toothbrush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 577185` run on aarch64-darwin

1 package built:
- entire

Both `entire` and `git-remote-entire` land in `result/bin`; the helper was exercised against a live `entire://` remote (capabilities + ref listing).
