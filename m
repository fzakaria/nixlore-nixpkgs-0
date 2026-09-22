From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ath9k-htc-blobless-firmware{,-unstable}: fix build by switching to gcc14Stdenv
Date: Tue, 22 Sep 2026 18:57:14 +0000
Message-ID: <561916.c5782217571@nixpkgs.nixlore.dev>
In-Reply-To: <561916@nixpkgs.nixlore.dev>
References: <561916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561916#issuecomment-5782217571
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can't say i agree the fix aligns with the commit/pr title. Please adapt the title or use a gcc15-specific fix like a build flag or a patch.

Oops, my bad! I initially intended to apply fixes, but the 14-year-old codebase was taking more time than expected. Fixing one thing just surfaced more errors, so I decided to switch to gcc14Stdenv for now and I forgot to update title. Done! Thank you!
