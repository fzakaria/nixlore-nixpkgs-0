From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] idris2: Move to by-name, clean-up, add `withPackages` helper, make unwrapped compiler
Date: Mon, 22 Sep 2025 15:25:38 +0000
Message-ID: <445120.rc2368998185@nixpkgs.nixlore.dev>
In-Reply-To: <445120.rc2368490451@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev> <445120.rc2368490451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120#discussion_r2368998185
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/idris2/unwrapped.nix b/pkgs/by-name/id/idris2/unwrapped.nix
> @@ -0,0 +1,140 @@
> [...]
> +  ];
> +  checkFlags = [
> +    "INTERACTIVE="
> +    "IDRIS2_DATA=${libsupportShare}"
> +    "IDRIS2_LIBS=${libsupportLib}"
> +    "TEST_IDRIS2_DATA=${libsupportShare}"
> +    "TEST_IDRIS2_LIBS=${libsupportLib}"
> +    "TEST_IDRIS2_SUPPORT_DIR=${libsupportLib}"

Yeah I noticed, but it doesn't effect it at all so I just put it in.
