From: "LouisJalouzot" <LouisJalouzot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foldersync-desktop: init at 2.8.5
Date: Tue, 20 Jan 2026 22:06:41 +0000
Message-ID: <475273.c3775175564@nixpkgs.nixlore.dev>
In-Reply-To: <475273@nixpkgs.nixlore.dev>
References: <475273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475273#issuecomment-3775175564
X-GitHub-Login: LouisJalouzot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage, I went with your second alternative, I've factored the common attributes (`pname`, `version`, `src`, `meta`, and `passthru`) into a `let in` block. However, because of this, I couldn't keep the `meta` attribute at the end of the file as suggested by @gaelj.

I continue to force push changes so that the PR has only the 2 essential commit, new maintainer and package introduction. Tell me if it's too annoying to review and I'll switch to regular commits.

Builds succeeded on all platforms, c.f. those `nixpkgs-review-gha` [logs](https://github.com/LouisJalouzot/nixpkgs-review-gha/actions/runs/21188358173).
