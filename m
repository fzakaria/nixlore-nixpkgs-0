From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: make compound licenses the default
Date: Tue, 03 Nov 2026 22:22:34 +0000
Message-ID: <568049.rc4461157090@nixpkgs.nixlore.dev>
In-Reply-To: <568049.rc4461086344@nixpkgs.nixlore.dev>
References: <568049@nixpkgs.nixlore.dev> <568049.rc4461086344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568049#discussion_r4461157090
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -227,23 +228,75 @@ If this list is not empty, the package is marked as "insecure", meaning that it
> [...]
> +  lib.licenses.gpl2Only
> +  lib.licenses.cc-by-30
> +]
> +```
> +
> +#### `lib.licenses.WITH license exception` {#lib.licenses.WITH}
> +
> +If the license text is modified from the original, use `WITH`.

See https://spdx.github.io/spdx-spec/v3.0.1/annexes/spdx-license-expressions/:

> Additive "WITH" operator
>
> Sometimes license texts are found with additional text, which might or might not modify the original license terms.
>
> In this case, use the binary "WITH" operator to construct a new license expression to represent the special situation. A valid <license-expression> is where the left operand is a <simple-expression> value and the right operand is a <addition-expression> that represents the additional text.

Ie. the use of WITH is very broad, not just for extra permissions
