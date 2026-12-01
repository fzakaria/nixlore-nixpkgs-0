From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: refactor replace-workspace-values to reduce code duplication
Date: Tue, 01 Dec 2026 19:51:53 +0000
Message-ID: <596092.c7323580206@nixpkgs.nixlore.dev>
In-Reply-To: <596092@nixpkgs.nixlore.dev>
References: <596092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596092#issuecomment-7323580206
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite the low rebuild count this needs to target staging to build on top of https://github.com/NixOS/nixpkgs/commit/007a1dad00630c85deaf1f3d10f90693c2f46727 . But I don't want to rebuild the world again so I'll probably keep this drafted until I can rebase it onto master without conflicts.
