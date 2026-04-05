From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] unifi: mark vulnerable
Date: Sun, 05 Apr 2026 23:36:43 +0000
Message-ID: <501798.rc3037497646@nixpkgs.nixlore.dev>
In-Reply-To: <501798.patch.e1d4673b29e3@nixpkgs.nixlore.dev>
References: <501798@nixpkgs.nixlore.dev> <501798.patch.e1d4673b29e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501798#discussion_r3037497646
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unifi/package.nix b/pkgs/by-name/un/unifi/package.nix
> @@ -42,6 +42,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      homepage = "https://www.ui.com";
>      description = "Controller for Ubiquiti UniFi access points";
>      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
> +    knownVulnerabilities = [
> +      "The following vulnerabilities are fixed in version 9.0.118 and 10.1.89:"
> +      "CVE-2026-22557 (CVSSv3.1 10.0/Critical)"
> +      "CVE-2026-22558 (CVSSv3.1 7.7/High)"
> +      "Version 10.1.89 is packaged in Nixpkgs' unstable branch, and contains some breaking changes compared to this version."

It would be nice to have any hints or breadcrumbs about *what* breaking changes I must immediately deal with.
