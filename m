From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woxi: init at 0.3.0
Date: Thu, 13 Aug 2026 17:32:34 +0000
Message-ID: <542702.rc3777643733@nixpkgs.nixlore.dev>
In-Reply-To: <542702.patch.0aaabe42e950@nixpkgs.nixlore.dev>
References: <542702@nixpkgs.nixlore.dev> <542702.patch.0aaabe42e950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542702#discussion_r3777643733
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/woxi/package.nix b/pkgs/by-name/wo/woxi/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "woxi";
> +  version = "0.2.0";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchCrate {
> +    inherit (finalAttrs) pname version;
> +    # The crate ships both `README.md` and `readme.md`, so unpacking it

Is this still true? When I packaged 0.1 and 0.2 I was able to use plain `fetchFromGitHub`

https://github.com/ad-si/Woxi/blob/main/README.md
https://github.com/ad-si/Woxi/blob/main/readme.md


Maybe I'm missing something in how fetchCrate is different?
