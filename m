From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [nixos-26.05] fittrackee: mark as insecure by GHSA-rc38-72q6-pc7w
Date: Thu, 13 Aug 2026 22:13:09 +0000
Message-ID: <551140.rc3779510978@nixpkgs.nixlore.dev>
In-Reply-To: <551140.patch.7feae94c6a88@nixpkgs.nixlore.dev>
References: <551140@nixpkgs.nixlore.dev> <551140.patch.7feae94c6a88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551140#discussion_r3779510978
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fittrackee/package.nix b/pkgs/by-name/fi/fittrackee/package.nix
> @@ -112,5 +112,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
>        tebriel
>        traxys
>      ];
> +    knownVulnerabilities =
> +      # https://github.com/SamR1/FitTrackee/security/advisories/GHSA-rc38-72q6-pc7w
> +      lib.optionals (lib.versionOlder finalAttrs.version "1.3.4") [

```suggestion
      [
```
