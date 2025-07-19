From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ERR_PNPM_NO_OFFLINE_TARBALL for various PNPM packages
Date: Sat, 19 Jul 2025 11:03:33 +0000
Message-ID: <426636.c3092281108@nixpkgs.nixlore.dev>
In-Reply-To: <426636@nixpkgs.nixlore.dev>
References: <426636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426636#issuecomment-3092281108
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug is not reproducible on my main machine, but it is on a VM (with similar, stripped down and older configuration) using the command `nom build nixpkgs/4e08a348d4fb9a9583506fccdafa7a54c1b72ea8#renovate`

The bug is likely introduced in staging, unrelated to `pnpm` updates and changes, [bad commit](https://github.com/NixOS/nixpkgs/commit/fa271535bb2d6e413c96df1335950aae5ee933d0), [good commit](https://github.com/NixOS/nixpkgs/commit/829f8bb29dad98a6af914cd3182bcd6dd4e1f1cd) with the `typespec` package
