From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] cloudflare-warp: add darwin support, 2025.9.558 -> 2025.10.186.0
Date: Wed, 21 Jan 2026 05:51:07 +0000
Message-ID: <481599.c3776314809@nixpkgs.nixlore.dev>
In-Reply-To: <481599@nixpkgs.nixlore.dev>
References: <481599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481599#issuecomment-3776314809
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the failing `PR / Check / cherry-pick` workflow is coming from https://github.com/NixOS/nixpkgs/pull/463218. The `versionCheckProgramArg = "--version";` line is no longer required after we check for `--version` first, so that review can be dismissed.
