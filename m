From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] librechat: mark vulnerable
Date: Tue, 28 Apr 2026 10:16:36 +0000
Message-ID: <513974.rc3153244248@nixpkgs.nixlore.dev>
In-Reply-To: <513974.patch.84cda4461c4b@nixpkgs.nixlore.dev>
References: <513974@nixpkgs.nixlore.dev> <513974.patch.84cda4461c4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513974#discussion_r3153244248
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librechat/package.nix b/pkgs/by-name/li/librechat/package.nix
> @@ -92,5 +92,9 @@ buildNpmPackage rec {
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ niklaskorz ];
>      mainProgram = "librechat-server";
> +    knownVulnerabilities = [
> +      "CVE-2026-34371"

This only affects 0.8.3.
