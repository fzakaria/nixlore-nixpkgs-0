From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyfakefs: remove pandas from nativeCheckInputs by default, modernize
Date: Fri, 28 Aug 2026 08:55:05 +0000
Message-ID: <548434.c5450495637@nixpkgs.nixlore.dev>
In-Reply-To: <548434@nixpkgs.nixlore.dev>
References: <548434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548434#issuecomment-5450495637
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm interpreting that report correctly, for `python311Packages` and `python315Packages` the build was failing before (on `aarch64-linux`), but the failures have now moved to the "extra" tests while the build itself succeeds?
