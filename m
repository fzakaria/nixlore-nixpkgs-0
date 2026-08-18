From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badkeys: fix tests
Date: Tue, 18 Aug 2026 06:11:01 +0000
Message-ID: <553608.rc3801476682@nixpkgs.nixlore.dev>
In-Reply-To: <553608.patch.24827d9bdeda@nixpkgs.nixlore.dev>
References: <553608@nixpkgs.nixlore.dev> <553608.patch.24827d9bdeda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553608#discussion_r3801476682
X-GitHub-Login: phanirithvij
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

maybe use `fetchpatch2`?
