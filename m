From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jellyseerr: rename jellyseerr to seerr
Date: Wed, 18 Mar 2026 14:32:45 +0000
Message-ID: <500782.rc2953864967@nixpkgs.nixlore.dev>
In-Reply-To: <500782.patch.849bac24f8d1@nixpkgs.nixlore.dev>
References: <500782@nixpkgs.nixlore.dev> <500782.patch.849bac24f8d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500782#discussion_r2953864967
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md

I think this commit should be folded into the rename. IIUC according the the contribution guidelines there should be 3 commits.

1. Add maintainer.
2. Rename package.
3. Rename module.
4. Change to new state path (can be folded into 3 if 3 is a pure rename and preserves the old path).
