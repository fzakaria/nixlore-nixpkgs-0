From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Sun, 23 Aug 2026 18:34:42 +0000
Message-ID: <513864.rc3839273398@nixpkgs.nixlore.dev>
In-Reply-To: <513864.patch.7c6f510ed3fa@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev> <513864.patch.7c6f510ed3fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#discussion_r3839273398
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfium/package.nix b/pkgs/by-name/pd/pdfium/package.nix
> @@ -0,0 +1,484 @@
> [...]
> +  gtestHash = sources.gtest.hash;
> +  generateShimHeadersHash = sources.generateShimHeaders.hash;
> +  testFontsRev = sources.testFonts.rev;
> +  testFontsHash = sources.testFonts.hash;
> +  testFontsBundleObject = sources.testFonts.bundle.object;
> +  testFontsBundleHash = sources.testFonts.bundle.hash;
> +  simdutfRev = sources.simdutf.rev;
> +  simdutfHash = sources.simdutf.hash;

I only checked a handful of these, but they seem to be mostly used once, so we could just inline them and make things a little bit less templatey.
