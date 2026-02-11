From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfding: update patch hash
Date: Wed, 11 Feb 2026 10:45:55 +0000
Message-ID: <489356.rc2792585965@nixpkgs.nixlore.dev>
In-Reply-To: <489356.rc2792138928@nixpkgs.nixlore.dev>
References: <489356@nixpkgs.nixlore.dev> <489356.rc2792138928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489356#discussion_r2792585965
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
> @@ -27,7 +27,7 @@ python.pkgs.buildPythonPackage (finalAttrs: {
>      # https://github.com/mrmn2/PdfDing/pull/248
>      (fetchpatch2 {
>        url = "https://github.com/mrmn2/PdfDing/pull/248/commits/8f6900dddd1dbbe1a1024a484f63b792dd022f99.patch?full_index=1";

Ahh, the PR was merged. Didn't notice that when I looked at the link.

Actually, it has been merged as https://github.com/mrmn2/PdfDing/commit/24df5a82ffb1d60162978791b716f67d20128a22, but the hash is the same as yours.

But you are right, using `/pull/` urls for patches is bad and waiting for a hash mismatch. I think it actually discouraged in the docs somewhere, but I can't find it at the moment.
