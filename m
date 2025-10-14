From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] target-isns: fix build with cmake4
Date: Tue, 14 Oct 2025 07:43:22 +0000
Message-ID: <451890.rc2428213736@nixpkgs.nixlore.dev>
In-Reply-To: <451890.patch.8fab62c064c5@nixpkgs.nixlore.dev>
References: <451890@nixpkgs.nixlore.dev> <451890.patch.8fab62c064c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451890#discussion_r2428213736
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/target-isns/package.nix b/pkgs/by-name/ta/target-isns/package.nix
> @@ -26,6 +26,12 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/open-iscsi/target-isns/commit/3d0c47dd89bcf83d828bcc22ecaaa5f58d78b58e.patch";
>        sha256 = "1x2bkc1ff15621svhpq1r11m0q4ajv0j4fng6hm7wkkbr2s6d1vx";
>      })
> +
> +    # Fix CMake minimal version required
> +    (fetchpatch {

```suggestion
    (fetchpatch {
      name = "minimal-cmake-version";
```
