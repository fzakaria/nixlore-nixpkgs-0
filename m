From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 2.2.3 -> 2.3.1
Date: Sat, 22 Nov 2025 05:34:22 +0000
Message-ID: <463349.rc2552189515@nixpkgs.nixlore.dev>
In-Reply-To: <463349.patch.936f1a6066df@nixpkgs.nixlore.dev>
References: <463349@nixpkgs.nixlore.dev> <463349.patch.936f1a6066df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463349#discussion_r2552189515
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extism-js/package.nix b/pkgs/by-name/ex/extism-js/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  version = "1.5.1";
> +  tag = "v${version}";
> +  system = lib.replaceStrings [ "darwin" ] [ "macos" ] stdenvNoCC.hostPlatform.system;
> +  hashes = {
> +    aarch64-darwin = "sha256-BHld8Dwwd6fexc05oHOIawa5PtGZAI61wQGWE8T+iMs=";
> +    aarch64-linux = "sha256-KM3/y31OdLmEAcc48TSLmXei2GD6FhOHYlD7W/ErP+I=";
> +    x86_64-darwin = "sha256-cE0JJK92pTJyGnHEZ7wA6+dpMvVOTMzFM2Mkwfy5kbQ=";
> +    x86_64-linux = "sha256-9qSjqPFmUaUnpGQ/ldIpyFSgTWbUYozcckpYxpm5PJU=";

rip freebsd, lol. Hopefully by the time I care about making this work again we've merged 463349.
