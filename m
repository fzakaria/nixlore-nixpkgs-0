From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] minimal-bootstrap: Cross-compile to any *-linux platform
Date: Wed, 04 Mar 2026 03:31:15 +0000
Message-ID: <494106.c3995023858@nixpkgs.nixlore.dev>
In-Reply-To: <494106@nixpkgs.nixlore.dev>
References: <494106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494106#issuecomment-3995023858
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR does a lot of things at once. I get that these are interrelated (you need all of them for the cross-bootstrap to work!), but it makes review hard. If any of the standalone fixes (elfutils patch, diffutils configurePlatforms, coreutils hangup fix, etc.) can be split into separate PRs that land independently, that'd make the core bootstrap refactor easier to review in isolation.
