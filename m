From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyscf: 2.12.0 -> 2.12.1
Date: Mon, 09 Feb 2026 10:02:46 +0000
Message-ID: <487868.c3870696572@nixpkgs.nixlore.dev>
In-Reply-To: <487868@nixpkgs.nixlore.dev>
References: <487868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487868#issuecomment-3870696572
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AssertionError: np.float64(5.686866711302065e-25) != 0 within 24 places

What an error ... One of the many many too tight numerical thresholds in the PySCF test suite. I will just disable this test.
