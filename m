From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyfakefs: remove pandas from nativeCheckInputs by default, modernize
Date: Fri, 28 Aug 2026 09:32:31 +0000
Message-ID: <548434.c5450885639@nixpkgs.nixlore.dev>
In-Reply-To: <548434@nixpkgs.nixlore.dev>
References: <548434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548434#issuecomment-5450885639
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I'm interpreting that report correctly, for `python311Packages` and `python315Packages` the build was failing before (on `aarch64-linux`), but the failures have now moved to the "extra" tests while the build itself succeeds?

Sorta. The failure before was in a dependency rather than the package itself; the package now builds successfully and the dependency failures have moved to the "extra" tests.
