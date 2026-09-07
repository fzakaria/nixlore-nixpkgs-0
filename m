From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skggm: init at 0.2.8-unstable-2025-06-14
Date: Mon, 07 Sep 2026 11:15:52 +0000
Message-ID: <559907.rc3949184511@nixpkgs.nixlore.dev>
In-Reply-To: <559907.r5131337589@nixpkgs.nixlore.dev>
References: <559907@nixpkgs.nixlore.dev> <559907.r5131337589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559907#discussion_r3949184511
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nilearn/default.nix b/pkgs/development/python-modules/nilearn/default.nix
> @@ -48,6 +48,12 @@ buildPythonPackage (finalAttrs: {
> [...]
>    ];
>  
> +  # nilearn excludes scikit-learn 1.9.0 due to a sluggish HTML repr bug,
> +  # which is fixed by the patch applied to python3Packages.scikit-learn.
> +  pythonRelaxDeps = [
> +    "scikit-learn"
> +  ];
> +

This will land in #559933. Let's wait for it to be merged.
