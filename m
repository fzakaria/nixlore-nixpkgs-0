From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kconfig-language-server: add package
Date: Mon, 11 May 2026 04:53:59 +0000
Message-ID: <483658.rc3216426454@nixpkgs.nixlore.dev>
In-Reply-To: <483658.patch.6c24adb785c1@nixpkgs.nixlore.dev>
References: <483658@nixpkgs.nixlore.dev> <483658.patch.6c24adb785c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483658#discussion_r3216426454
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kconfig-language-server/package.nix b/pkgs/by-name/kc/kconfig-language-server/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "kconfig-language-server";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "anakin4747";
> +    repo = pname;
> +    rev = version;

```suggestion
    tag = version;
```
