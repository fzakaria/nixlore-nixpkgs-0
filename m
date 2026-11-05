From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildJavaPackage: init
Date: Thu, 05 Nov 2026 13:27:01 +0000
Message-ID: <571763.rc4480997077@nixpkgs.nixlore.dev>
In-Reply-To: <571763.rc4253283809@nixpkgs.nixlore.dev>
References: <571763@nixpkgs.nixlore.dev> <571763.rc4253283809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571763#discussion_r4480997077
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/java.section.md b/doc/languages-frameworks/java.section.md
> @@ -133,3 +133,56 @@ OpenJDK. For instance, to use the GNU Java Compiler:
> [...]
> +The builder installs `${jarName}-${version}.jar` and a `${jarName}.jar` symlink into `$out/share/java/`.
> +
> +### Attribute reference {#sec-java-buildJavaPackage-attributes}
> +
> +`buildJavaPackage` accepts standard `stdenvNoCC.mkDerivation` attributes, plus:
> +
> +* `jdk` (optional, default `buildPackages.jdk`): Compiler package for `nativeBuildInputs`.
> +* `javaRelease` (optional, default `8`): Target Java release version passed to `javac --release`. Set to `null` to omit `--release` and pass custom `-source` and `-target` flags in `javacFlags`.

I agree, I defaulted it to null.
