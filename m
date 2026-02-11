From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfding: update patch hash
Date: Wed, 11 Feb 2026 09:06:08 +0000
Message-ID: <489356.rc2792138928@nixpkgs.nixlore.dev>
In-Reply-To: <489356.patch.68bac8ffda9f@nixpkgs.nixlore.dev>
References: <489356@nixpkgs.nixlore.dev> <489356.patch.68bac8ffda9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489356#discussion_r2792138928
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
> @@ -27,7 +27,7 @@ python.pkgs.buildPythonPackage (finalAttrs: {
>      # https://github.com/mrmn2/PdfDing/pull/248
>      (fetchpatch2 {
>        url = "https://github.com/mrmn2/PdfDing/pull/248/commits/8f6900dddd1dbbe1a1024a484f63b792dd022f99.patch?full_index=1";

Thanks for noticing this, the fix here is the url should be `https://github.com/mrmn2/PdfDing/commit/8f6900dddd1dbbe1a1024a484f63b792dd022f99.patch?full_index=1` and the new hash is `sha256-N3FtPQGSOFeUbVcinXK9kJM6hZOn4YdJJVWe4VXb8pE=`

The patch file was changed by github

```diff
- index 8a20bd8..66dd815 100644
+ index 8a20bd8a..66dd8156 100644
```

is the difference 

on a side note, there's a lot of such patches in nixpkgs which could inevitably start to change like this one did.

```
$ rg '".*/pull/.*(patch|diff)' -tnix
```
