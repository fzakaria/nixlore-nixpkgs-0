From: "Sm00shed" <Sm00shed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ladybird - Web-Reachable Code Execution via Dangling FunctionType Reference in WebAssembly ESM Integration
Date: Fri, 11 Sep 2026 13:26:58 +0000
Message-ID: <538210.c5635115801@nixpkgs.nixlore.dev>
In-Reply-To: <538210@nixpkgs.nixlore.dev>
References: <538210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538210#issuecomment-5635115801
X-GitHub-Login: Sm00shed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 @fgaz @LeSuisse @06kellyjac

The fix exists upstream. It was merged into master via PR [#11606](https://github.com/LadybirdBrowser/ladybird/pull/11606)

Issue: https://github.com/LadybirdBrowser/ladybird/issues/11569
Fix (merged): https://github.com/LadybirdBrowser/ladybird/pull/11606
CVE: https://www.cve.org/CVERecord?id=CVE-2026-58592

Is it possible to remove the knownVulnerabilities entry and update the package to a post-fix commit?

Also the package is missing some dependencies compared to what Ladybird actually needs:
harfbuzz, libjpeg-turbo, libpng, libxml2, sqlite, zlib, freetype, brotli, lcms2, zstd, libidn2, libpsl, cpptrace, vulkan-loader, vulkan-memory-allocator, vulkan-headers, libGL, libxkbcommon, glib, libdrm, wuffs

icu78 was also adjusted to the exact version.

It would be great to get the package working again before the alpha. :)

Sm00shed
