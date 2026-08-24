From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Mon, 24 Aug 2026 04:51:43 +0000
Message-ID: <513864.rc3840782507@nixpkgs.nixlore.dev>
In-Reply-To: <513864.rc3839273398@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev> <513864.rc3839273398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#discussion_r3840782507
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

Let me demonstrate what I mean, we can keep the generated json file definitely as that is easier.


```suggestion
  buildRev = sources.build.rev;
  buildHash = sources.build.hash;
  chromiumBuildtoolsHash = sources.chromiumBuildtools.hash;
  abseilRev = sources.abseil.rev;
  abseilHash = sources.abseil.hash;
  fastFloatRev = sources.fastFloat.rev;
  fastFloatHash = sources.fastFloat.hash;
  gtestRev = sources.gtest.rev;
  gtestHash = sources.gtest.hash;
  generateShimHeadersHash = sources.generateShimHeaders.hash;
  testFontsRev = sources.testFonts.rev;
  testFontsHash = sources.testFonts.hash;
  testFontsBundleObject = sources.testFonts.bundle.object;
  testFontsBundleHash = sources.testFonts.bundle.hash;
  simdutfRev = sources.simdutf.rev;
```
