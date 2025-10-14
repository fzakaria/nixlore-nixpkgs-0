From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle_7: mark as insecure
Date: Tue, 14 Oct 2025 20:42:27 +0000
Message-ID: <452022.rc2430410745@nixpkgs.nixlore.dev>
In-Reply-To: <452022.rc2430240886@nixpkgs.nixlore.dev>
References: <452022@nixpkgs.nixlore.dev> <452022.rc2430240886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452022#discussion_r2430410745
X-GitHub-Login: tomodachi94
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

I chose to link to endoflife.date because it's much more explicit about which versions are still supported, exactly. The official website is extremely generic.
