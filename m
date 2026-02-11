From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfding: update patch hash
Date: Wed, 11 Feb 2026 13:02:13 +0000
Message-ID: <489356.rc2793176764@nixpkgs.nixlore.dev>
In-Reply-To: <489356.rc2792138928@nixpkgs.nixlore.dev>
References: <489356@nixpkgs.nixlore.dev> <489356.rc2792138928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489356#discussion_r2793176764
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
> @@ -27,7 +27,7 @@ python.pkgs.buildPythonPackage (finalAttrs: {
>      # https://github.com/mrmn2/PdfDing/pull/248
>      (fetchpatch2 {
>        url = "https://github.com/mrmn2/PdfDing/pull/248/commits/8f6900dddd1dbbe1a1024a484f63b792dd022f99.patch?full_index=1";

It is discouraged and this anti pattern should have been caught in review
