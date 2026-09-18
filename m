From: "fstracke" <fstracke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [26.05] backport hamlib_4: fix severe CVE-2026-54634
Date: Fri, 18 Sep 2026 21:48:10 +0000
Message-ID: <564641.c5736585925@nixpkgs.nixlore.dev>
In-Reply-To: <564641@nixpkgs.nixlore.dev>
References: <564641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564641#issuecomment-5736585925
X-GitHub-Login: fstracke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, otherwise the build would fail as the interface of the hamlib has deprecated used functions.
