From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] picolibc: use stdenvNoLibc + depsBuildBuild; top-level: picolibc as a libc; lib/systems: add picolibc
Date: Tue, 07 Jul 2026 19:22:27 +0000
Message-ID: <537028.c4907752529@nixpkgs.nixlore.dev>
In-Reply-To: <537028@nixpkgs.nixlore.dev>
References: <537028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537028#issuecomment-4907752529
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the work in #371092 by @lzcunt (needs reviewers/mergers!), I added the lib/system stuff too since that was the goal: to allow Picolibc to be a libc in Nixpkgs.

It looks like there is a newer picolibc version, 1.8.11, but that can come later.
