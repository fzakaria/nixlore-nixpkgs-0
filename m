From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxslt: fix chromium patches
Date: Sat, 14 Nov 2026 17:31:16 +0000
Message-ID: <588273.r5906096182@nixpkgs.nixlore.dev>
In-Reply-To: <588273@nixpkgs.nixlore.dev>
References: <588273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588273#pullrequestreview-5906096182
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looked a bit at what Chromium does. We now use all security relevant patches that Chromium also uses for their libxslt. We don't include https://github.com/chromium/chromium/blob/61cab3f77203671e09402e68738aa217632aed8d/third_party/libxslt/chromium/0004-Use-a-dedicated-node-type-to-maintain-the-list-of-ca.patch, but that one is not security relevant.

Built `libxslt`, `asciidoc` and `python314Packages.lxml` on x86_64-linux and aarch64-darwin.

Reviewed-by: hesiod <hesiod@users.noreply.github.com>
