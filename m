From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.botan-bindings: Fix broken package AND haskellPackages.botan-low: Skip failing tests
Date: Mon, 04 Aug 2025 20:19:00 +0000
Message-ID: <430146.c3152223098@nixpkgs.nixlore.dev>
In-Reply-To: <430146@nixpkgs.nixlore.dev>
References: <430146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430146#issuecomment-3152223098
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also fixed botan-low, because it is a cryptography related package I didn't just want to simply disable all the tests, but individually listed all the testcases I want to skip
