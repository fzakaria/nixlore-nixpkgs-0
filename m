From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildJavaPackage: init
Date: Sat, 21 Nov 2026 12:41:07 +0000
Message-ID: <571763.rc4652516560@nixpkgs.nixlore.dev>
In-Reply-To: <571763.patch.59a82b3fc551@nixpkgs.nixlore.dev>
References: <571763@nixpkgs.nixlore.dev> <571763.patch.59a82b3fc551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571763#discussion_r4652516560
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/java.section.md b/doc/languages-frameworks/java.section.md
> @@ -133,3 +133,56 @@ OpenJDK. For instance, to use the GNU Java Compiler:
>  
>  Here, Ant will automatically use `gij` (the GNU Java Runtime) instead of
>  the OpenJRE.
> +
> +## Package Java libraries with `buildJavaPackage` {#sec-java-buildJavaPackage}
> +
> +Package Java software that does not require Maven, Gradle, or Ant:

The heading indicates that this is about packaging *libraries*, but the function and the first sentence refers to "packages" and "software", which is broader than just "libraries".
