From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle_7: mark as insecure
Date: Sun, 02 Nov 2025 10:22:02 +0000
Message-ID: <452022.rc2484728691@nixpkgs.nixlore.dev>
In-Reply-To: <452022.rc2430240886@nixpkgs.nixlore.dev>
References: <452022@nixpkgs.nixlore.dev> <452022.rc2430240886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452022#discussion_r2484728691
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -342,6 +342,9 @@ rec {
>      version = "7.6.6";
>      hash = "sha256-Zz2XdvMDvHBI/DMp0jLW6/EFGweJO9nRFhb62ahnO+A=";
>      defaultJava = jdk17;
> +    meta.knownVulnerabilities = [
> +      "Gradle 7 no longer receives security updates with the release of Gradle 9 on 31 July 2025. https://endoflife.date/gradle"

Given endoflife.date was already used in Gradle 6 deprecation and it has a few other uses within nixpkgs, I think it is good enough to be shipped as is.
