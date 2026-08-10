From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pybraendstofpriser: init at 2.2.0
Date: Mon, 10 Aug 2026 21:34:27 +0000
Message-ID: <551272.rc3753557225@nixpkgs.nixlore.dev>
In-Reply-To: <551272.rc3753496480@nixpkgs.nixlore.dev>
References: <551272@nixpkgs.nixlore.dev> <551272.rc3753496480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551272#discussion_r3753557225
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybraendstofpriser/default.nix b/pkgs/development/python-modules/pybraendstofpriser/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  pythonImportsCheck = [ "pybraendstofpriser" ];
> +
> +  meta = {
> +    description = "Library for fetching fuel prices from Fuelprices.dk API";
> +    homepage = "https://github.com/MTrab/pybraendstofpriser";
> +    changelog = "https://github.com/MTrab/pybraendstofpriser/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.gpl3Only;

It's not explicitly listed as "GPL 3 or MIT", so I'm not comfortable making this change. If you're not comfortable with merging as-is with GPL 3, I'd prefer to wait for clarification from upstream.
