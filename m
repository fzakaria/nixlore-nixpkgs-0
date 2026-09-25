From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdk-ciel: 3.0.0 -> 3.0.1
Date: Fri, 25 Sep 2026 06:20:53 +0000
Message-ID: <566590.c5827856669@nixpkgs.nixlore.dev>
In-Reply-To: <566590@nixpkgs.nixlore.dev>
References: <566590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566590#issuecomment-5827856669
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

librelane fails against ciel 3.0.0 because it pins `ciel>=2.3.1,<3` in its `pyproject.toml`, and that pin isn't relaxed in nixpkgs. Opened #566725 to relax the pin (verified the ciel APIs librelane actually uses are unaffected) and carry this bump along with it. Closing this one in favor of #566725 once that merges.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
