From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.astro-build.astro-vscode: 2.16.20 -> 2.17.4
Date: Sun, 15 Nov 2026 20:37:22 +0000
Message-ID: <586822.c6900989307@nixpkgs.nixlore.dev>
In-Reply-To: <586822@nixpkgs.nixlore.dev>
References: <586822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586822#issuecomment-6900989307
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This update failed on `x86_64-linux` and caused my system rebuild to fail due to a merged hash mismatch

Seems that it randomly gives one of two hashes....

```
❯ nix-prefetch-url https://astro-build.gallery.vsassets.io/_apis/public/gallery/publisher/astro-build/extension/astro-vscode/2.17.4/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage
path is '/nix/store/lqnqdnvgljpc7ysgnfbzmlhr96w0v4sq-Microsoft.VisualStudio.Services.VSIXPackage'
18c6fibv6cvsg1qim5ggnsx4b4ij4y9jc114wnnxm2kag34jdiqb
❯ nix-prefetch-url https://astro-build.gallery.vsassets.io/_apis/public/gallery/publisher/astro-build/extension/astro-vscode/2.17.4/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage
path is '/nix/store/m36i9p7lr449449vfkkix4j1shjxkpn6-Microsoft.VisualStudio.Services.VSIXPackage'
11ivcjrsqsrdnaf9l31z1c27sl9z54fgs79p4h1300q9iaqrc495
❯ nix-prefetch-url https://astro-build.gallery.vsassets.io/_apis/public/gallery/publisher/astro-build/extension/astro-vscode/2.17.4/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage
path is '/nix/store/m36i9p7lr449449vfkkix4j1shjxkpn6-Microsoft.VisualStudio.Services.VSIXPackage'
11ivcjrsqsrdnaf9l31z1c27sl9z54fgs79p4h1300q9iaqrc495
❯ nix-prefetch-url https://astro-build.gallery.vsassets.io/_apis/public/gallery/publisher/astro-build/extension/astro-vscode/2.17.4/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage
path is '/nix/store/lqnqdnvgljpc7ysgnfbzmlhr96w0v4sq-Microsoft.VisualStudio.Services.VSIXPackage'
18c6fibv6cvsg1qim5ggnsx4b4ij4y9jc114wnnxm2kag34jdiqb
❯ nix-prefetch-url https://astro-build.gallery.vsassets.io/_apis/public/gallery/publisher/astro-build/extension/astro-vscode/2.17.4/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage
path is '/nix/store/lqnqdnvgljpc7ysgnfbzmlhr96w0v4sq-Microsoft.VisualStudio.Services.VSIXPackage'
18c6fibv6cvsg1qim5ggnsx4b4ij4y9jc114wnnxm2kag34jdiqb
```
