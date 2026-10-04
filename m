From: "ArtifyCZ" <ArtifyCZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbsd.make: fix broken build for linux
Date: Sun, 04 Oct 2026 22:36:29 +0000
Message-ID: <565687.c5985207657@nixpkgs.nixlore.dev>
In-Reply-To: <565687@nixpkgs.nixlore.dev>
References: <565687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565687#issuecomment-5985207657
X-GitHub-Login: ArtifyCZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Rebased onto the current nixpkgs master
- Replaced `linux` with `__linux__` in the patch for consistency with the NetBSD codebase
- Added a separate commit that updates the whole package set to NetBSD 9.5 (latest and final release from the netbsd-9 stable branch)
