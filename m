From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] windows.sdk: init at 17.14.9+36310.24.-july.2025-
Date: Tue, 29 Jul 2025 07:12:22 +0000
Message-ID: <429005.rc2238768218@nixpkgs.nixlore.dev>
In-Reply-To: <429005.rc2238560190@nixpkgs.nixlore.dev>
References: <429005@nixpkgs.nixlore.dev> <429005.rc2238560190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429005#discussion_r2238768218
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/msvcSdk/default.nix b/pkgs/os-specific/windows/msvcSdk/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +      homepage = "https://developer.microsoft.com/en-us/windows/downloads/windows-sdk/";
> +      maintainers = [ lib.maintainers.RossSmyth ];
> +      license = {
> +        deprecated = false;
> +        fullName = "Microsoft Software License Terms";
> +        shortName = "msvc";
> +        spdxId = "unknown";
> +        url = "https://www.visualstudio.com/license-terms/mt644918/";

Nvm ignore this I didn't check the additional function to accept visualstudio licence.
