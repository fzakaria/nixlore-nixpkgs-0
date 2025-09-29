From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-desktop: 1.9.0 -> 1.9.1
Date: Mon, 29 Sep 2025 11:30:18 +0000
Message-ID: <447123.rc2387610092@nixpkgs.nixlore.dev>
In-Reply-To: <447123.patch.9aaa76aaf233@nixpkgs.nixlore.dev>
References: <447123@nixpkgs.nixlore.dev> <447123.patch.9aaa76aaf233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447123#discussion_r2387610092
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonmail-desktop/package.nix b/pkgs/by-name/pr/protonmail-desktop/package.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation {
>  
>    src = fetchurl {
>      url = "https://proton.me/download/mail/linux/${version}/ProtonMail-desktop-beta.deb";
> -    sha256 = "sha256-8gUkWDBLzilmLrZCHRjf8EPYrjyHpwpA7ZIU4FQ1azA=";
> +    sha256 = "sha256-P2i/uX++F1JUgwSUyndYazjLSCK1mP+XSGICPUoo1VE=";

```suggestion
    hash = "sha256-P2i/uX++F1JUgwSUyndYazjLSCK1mP+XSGICPUoo1VE=";
```
