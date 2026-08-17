From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badkeys: fix tests
Date: Mon, 17 Aug 2026 11:06:36 +0000
Message-ID: <553608.rc3795809441@nixpkgs.nixlore.dev>
In-Reply-To: <553608.rc3795757167@nixpkgs.nixlore.dev>
References: <553608@nixpkgs.nixlore.dev> <553608.rc3795757167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553608#discussion_r3795809441
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/badkeys/package.nix b/pkgs/by-name/ba/badkeys/package.nix
> @@ -18,6 +18,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      hash = "sha256-i6wKe3djZL2tHjq3UrC+edU6Gz8EYSXSUry61BaI0v4=";
>    };
>  
> +  patches = [
> +    # TODO: remove on version > 0.0.19
> +    ./0001-Adapt-tests-for-rsainvalid-check-for-latest-Python-c.patch
> +    ./0002-Add-test-for-Diffie-Hellman-DH-key.patch
> +  ];

There was (https://github.com/badkeys/badkeys/commit/c39c4fd2b23c25ff63da32c5d5c7f5feac0539ff), but it's not relevant to the fix, so I didn't include it.
