From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.42.2 -> 2.42.3
Date: Fri, 04 Sep 2026 17:11:17 +0000
Message-ID: <559888.c5543981273@nixpkgs.nixlore.dev>
In-Reply-To: <559888@nixpkgs.nixlore.dev>
References: <559888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559888#issuecomment-5543981273
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can merge this if we really want to, FWIW this is from the mailing list

```
The fix for CVE-2026-78408 shipped in util-linux v2.41.6 and v2.42.3 was
insufficient due to a wrong cherry-pick — only the O_CLOEXEC defense-in-depth
changes were backported, but the actual fix that closes the cgroup.procs file
descriptor after use was not included.

Additionally, v2.41.6 and v2.42.3 contain build issues.

New releases v2.41.7 and v2.42.4 with the complete fix and build
corrections will follow shortly.

Affected versions: all util-linux with --join-cgroup support (v2.39+)

Upstream commit:
https://github.com/util-linux/util-linux/commit/afe067c97
```
