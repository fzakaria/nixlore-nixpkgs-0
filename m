From: "dpaulat" <dpaulat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercell-wx: 0.5.3 -> 0.6.1
Date: Mon, 20 Jul 2026 04:42:26 +0000
Message-ID: <543607.c5018859846@nixpkgs.nixlore.dev>
In-Reply-To: <543607@nixpkgs.nixlore.dev>
References: <543607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543607#issuecomment-5018859846
X-GitHub-Login: dpaulat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 15 is now supported, so the custom build environment was removed.

Several patches have been incorporated upstream, and will be able to be removed with v0.6.2 (unreleased) or later:
- boost-1.89-compat.patch
- explicit-link-aws-crt.patch
- use-find-package.patch (partial)

Other dependency updates were made for changes between the last several versions.

This should be ready for review.
