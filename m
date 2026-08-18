From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badkeys: fix tests
Date: Tue, 18 Aug 2026 06:46:07 +0000
Message-ID: <553608.rc3801660033@nixpkgs.nixlore.dev>
In-Reply-To: <553608.rc3801476682@nixpkgs.nixlore.dev>
References: <553608@nixpkgs.nixlore.dev> <553608.rc3801476682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553608#discussion_r3801660033
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/badkeys/package.nix b/pkgs/by-name/ba/badkeys/package.nix
> @@ -18,6 +19,20 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      hash = "sha256-i6wKe3djZL2tHjq3UrC+edU6Gz8EYSXSUry61BaI0v4=";
>    };
>  
> +  patches = [
> +    # TODO: remove on version > 0.0.19
> +    (fetchpatch {

Will do. Didn't know [fetchpatch2 replaced fetchpatch](https://github.com/NixOS/nixpkgs/blob/bfa9e9c773f6c2553968bf460513cc52d1f6b850/pkgs/README.md#fetching-patches).
