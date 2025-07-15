From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snpeff: symlink to camelCase
Date: Tue, 15 Jul 2025 22:58:17 +0000
Message-ID: <425595.rc2208861851@nixpkgs.nixlore.dev>
In-Reply-To: <425595.patch.136b2e0c85dc@nixpkgs.nixlore.dev>
References: <425595@nixpkgs.nixlore.dev> <425595.patch.136b2e0c85dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425595#discussion_r2208861851
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snpeff/package.nix b/pkgs/by-name/sn/snpeff/package.nix
> @@ -31,8 +32,16 @@ stdenv.mkDerivation rec {
>      cp *.jar *.config $out/libexec/snpeff

```suggestion
    cp *.jar *.config ${./snpeff.py} $out/libexec/snpeff
```
