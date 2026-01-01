From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] throne: 1.0.8-unstable-2025-10-29 -> 1.0.13
Date: Thu, 01 Jan 2026 17:28:00 +0000
Message-ID: <475843.c3703928440@nixpkgs.nixlore.dev>
In-Reply-To: <475843@nixpkgs.nixlore.dev>
References: <475843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475843#issuecomment-3703928440
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have force-pushed some changes:
- removed a leftover file that I forgot to remove last time
- used `tag` in `fetchFromGitHub` instead of `rev`
- updated the patch to use a different name from `path` so that we don't have to delete the newly added `path` variable's declaration.
