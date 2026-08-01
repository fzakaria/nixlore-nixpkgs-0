From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyproxy: fix CVE-2026-54387, CVE-2026-54388 and CVE-2026-55202
Date: Sat, 01 Aug 2026 18:10:08 +0000
Message-ID: <547647.c5152723538@nixpkgs.nixlore.dev>
In-Reply-To: <547647@nixpkgs.nixlore.dev>
References: <547647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547647#issuecomment-5152723538
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we use `fetchpatch` instead of `fetchpath2` (`fetchpatch2` has some shortcomings for this usage)?

Thanks for the review! I’ve changed the full patch series to use fetchpatch with the repository commit hashes.
