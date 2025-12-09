From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ygege: init at 0.7.1
Date: Tue, 09 Dec 2025 01:09:23 +0000
Message-ID: <469008.rc2600693980@nixpkgs.nixlore.dev>
In-Reply-To: <469008.patch.5c7e0290af85@nixpkgs.nixlore.dev>
References: <469008@nixpkgs.nixlore.dev> <469008.patch.5c7e0290af85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469008#discussion_r2600693980
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yg/ygege/package.nix b/pkgs/by-name/yg/ygege/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "ygege";
> +  version = "0.6.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "UwUDev";
> +    repo = "ygege";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
https://github.com/NixOS/nixpkgs/blob/b7da1723356bf97098dc5fd2e86d9a4db43cddaa/doc/build-helpers/fetchers.chapter.md?plain=1#L770-L771
