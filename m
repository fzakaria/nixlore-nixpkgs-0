From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_9: add patches for CVE-2026-107675, CVE-2026-107676, CVE-2026-107677, CVE-2026-107696
Date: Sat, 17 Oct 2026 19:52:13 +0000
Message-ID: <575362.c6239962885@nixpkgs.nixlore.dev>
In-Reply-To: <575362@nixpkgs.nixlore.dev>
References: <575362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575362#issuecomment-6239962885
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Staging is not in the binary cache, thus I built ffmpeg and ffmpeg-headless on a master base (https://github.com/NixOS/nixpkgs/commit/5f02ea8e996e49336de66c1674070dff0bfea304) with this commit applied. The package files are the same on staging and on that base.

Please try basing PRs against staging on `git merge-base origin/master origin/staging`, that ensures that rebuild counts remain low-ish even for PRs against staging. Same for your other recent PRs.

Also, I don't really see a good reason to keep a Clause session link in the commit description.
