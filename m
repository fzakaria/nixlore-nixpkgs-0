From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gccrs, gcobol, ga68: improve support and package
Date: Mon, 01 Jun 2026 05:42:19 +0000
Message-ID: <507407.c4589867111@nixpkgs.nixlore.dev>
In-Reply-To: <507407@nixpkgs.nixlore.dev>
References: <507407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507407#issuecomment-4589867111
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `__structuredAttr` checks are still failing because while gcc has `__structuredAttrs = true`, the cc-wrapper doesn't. Should still be fine to merge with this, I doubt a cc-wrapper change for `__structuredAttrs`, which would need to go through staging, would merge anytime soon.
