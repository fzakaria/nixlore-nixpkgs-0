From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nrc-wrapper-go: init at v1.3.8-2
Date: Tue, 16 Sep 2025 18:01:13 +0000
Message-ID: <443525.rc2353260829@nixpkgs.nixlore.dev>
In-Reply-To: <443525.patch.7840794c5e0d@nixpkgs.nixlore.dev>
References: <443525@nixpkgs.nixlore.dev> <443525.patch.7840794c5e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443525#discussion_r2353260829
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nr/nrc-wrapper-go/package.nix b/pkgs/by-name/nr/nrc-wrapper-go/package.nix
> @@ -0,0 +1,31 @@
> +{
> +  fetchFromGitHub,
> +  lib,
> +  buildGoModule,
> +}:
> +buildGoModule rec {
> +  pname = "nrc-wrapper-go";
> +  version = "v1.3.8-2";

```suggestion
  version = "1.3.8-2";
```
versions must start with a digit: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
