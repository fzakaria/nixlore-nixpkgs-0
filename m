From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyproxy: fix CVE-2026-54387, CVE-2026-54388 and CVE-2026-55202
Date: Sat, 01 Aug 2026 11:40:12 +0000
Message-ID: <547647.r4834576928@nixpkgs.nixlore.dev>
In-Reply-To: <547647@nixpkgs.nixlore.dev>
References: <547647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547647#pullrequestreview-4834576928
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can we use `fetchpatch` instead of `fetchpath2` (`fetchpatch2` has some shortcomings for this usage)?
