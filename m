From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-multiplatform.lixPackageSets.lix_2_96.lix
Date: Mon, 07 Dec 2026 00:45:27 +0000
Message-ID: <598256.c7468234212@nixpkgs.nixlore.dev>
In-Reply-To: <598256@nixpkgs.nixlore.dev>
References: <598256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598256#issuecomment-7468234212
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems caused by the meson bump which has changed the rules on how to detect the build compilers. Your fix is probably the best thing to do here, can you send a change? Thanks.
Longer term, we may want to change in upstream Lix how we deal with the rustc_for_build and simplify things as the build triple is usually known.
