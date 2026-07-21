From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] doc: apply styleguide to the JavaScript languages-frameworks section
Date: Tue, 21 Jul 2026 09:15:48 +0000
Message-ID: <543682.rc3620880490@nixpkgs.nixlore.dev>
In-Reply-To: <543682.patch.4cdded4d02b8@nixpkgs.nixlore.dev>
References: <543682@nixpkgs.nixlore.dev> <543682.patch.4cdded4d02b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543682#discussion_r3620880490
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -70,36 +96,31 @@ Exceptions to this rule are:
> [...]
>  
>  ## Tool-specific instructions {#javascript-tool-specific}
>  
>  ### buildNpmPackage {#javascript-buildNpmPackage}
>  
> -`buildNpmPackage` allows you to package npm-based projects in Nixpkgs without the use of an auto-generated dependencies file.
> -It works by utilizing npm's cache functionality -- creating a reproducible cache that contains the dependencies of a project, and pointing npm to it.
> +`buildNpmPackage` packages npm projects in Nixpkgs without a generated dependencies file. It uses npm's cache such that `fetchNpmDeps` builds a reproducible cache from `package-lock.json`, and `npmConfigHook` points npm at that cache during the build.

I don't really find this sentence more compelling than the other one
