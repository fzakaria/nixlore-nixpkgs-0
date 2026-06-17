From: "bkaney" <bkaney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rh: init at 0.2.1
Date: Wed, 17 Jun 2026 04:07:24 +0000
Message-ID: <532525.c4725822523@nixpkgs.nixlore.dev>
In-Reply-To: <532525@nixpkgs.nixlore.dev>
References: <532525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532525#issuecomment-4725822523
X-GitHub-Login: bkaney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

✓ **Fixed nixpkgs-vet issue!**

Added `__structuredAttrs = true;` to the package definition. This is required by nixpkgs-vet for new packages in the `pkgs/by-name/` structure.

Changes now include:
- ✓ Code formatted properly (treefmt)
- ✓ Commit message fixed (nixpkgs conventions)
- ✓ __structuredAttrs enabled

CI should now pass all checks. Latest commit: 3280f6f2c7f57ee9246096b2b176bbfc3cfed25e
