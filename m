From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.prowlpy: 1.1.5 -> 2.0.0
Date: Fri, 15 May 2026 16:06:25 +0000
Message-ID: <518879.c4461352931@nixpkgs.nixlore.dev>
In-Reply-To: <518879@nixpkgs.nixlore.dev>
References: <518879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518879#issuecomment-4461352931
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please see [#401942 (comment)](https://github.com/NixOS/nixpkgs/pull/401942#issuecomment-2981251319) and surrounding issues / comments. TL;DR is that it's unfortunately not that easy.

I'm not sure I understand how the linked discussion argues against special-casing a non-existent `$SSL_CERT_FILE` (not `$NIX_SSL_CERT_FILE` btw). Could you elaborate?

FWIW, httpx should already support `$NIX_SSL_CERT_FILE` through our patched certifi, but only if `SSL_CERT_FILE` and `SSL_CERT_DIR` are unset: https://github.com/encode/httpx/blob/b5addb64f0161ff6bfe94c124ef76f6a1fba5254/httpx/_config.py#L34-L40.
