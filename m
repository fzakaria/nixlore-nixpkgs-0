From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg_25_experimental: init at 2.5.24
Date: Mon, 07 Dec 2026 05:04:30 +0000
Message-ID: <515601.c7472360584@nixpkgs.nixlore.dev>
In-Reply-To: <515601@nixpkgs.nixlore.dev>
References: <515601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515601#issuecomment-7472360584
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dstremur I've reviewed, and updated your commit with:

- Bump FreePG to `6099406aeebbb1447a3232bf57a742debcbab3cb` for https://gitlab.com/freepg/gnupg/-/merge_requests/35
- Added nixos tests, with fix for `--deprecated-supervised`
- Moved `25_static.patch` to `static.patch`, keeping only one

Builds on Linux x86_64 and Darwin aarch64.

Happy to merge once you confirm
