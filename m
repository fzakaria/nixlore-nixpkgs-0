From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Backport_to_Stable:_anki_25.09.4_=E2=86=92_26.09.3?=
Date: Sat, 07 Nov 2026 02:05:07 +0000
Message-ID: <580301.c6700763572@nixpkgs.nixlore.dev>
In-Reply-To: <580301@nixpkgs.nixlore.dev>
References: <580301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580301#issuecomment-6700763572
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for merging that @herbetom, appreciated.

I think we should merge it to stable too (I think first merge https://github.com/NixOS/nixpkgs/pull/582429, and then the backport of 26.09.4 should be a clean backport).

There's the possibility of some breakage, especially since anki's plugin interface exposes a lot of the package's internals, but overall I think if we balance the security changes with the somewhat low chance of changes breaking someone, the right thing to do is to update stable.
