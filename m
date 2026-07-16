From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fittrackee: 0.11.2 -> 1.3.3
Date: Thu, 16 Jul 2026 22:29:54 +0000
Message-ID: <444673.rc3599349686@nixpkgs.nixlore.dev>
In-Reply-To: <444673.patch.a16d05931dbd@nixpkgs.nixlore.dev>
References: <444673@nixpkgs.nixlore.dev> <444673.patch.a16d05931dbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444673#discussion_r3599349686
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fittrackee/package.nix b/pkgs/by-name/fi/fittrackee/package.nix
> @@ -105,8 +120,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
>  
>    meta = {
>      description = "Self-hosted outdoor activity tracker";
> -    homepage = "https://github.com/SamR1/FitTrackee";
> -    changelog = "https://github.com/SamR1/FitTrackee/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    homepage = "https://docs.fittrackee.org/en/index.html";
> +    changelog = "https://codeberg.org/FitTrackee/FitTrackee/src/commit/${finalAttrs.src.tag}/CHANGELOG.md";

technically
```suggestion
    changelog = "https://codeberg.org/FitTrackee/FitTrackee/src/tag/${finalAttrs.src.tag}/CHANGELOG.md";
```
