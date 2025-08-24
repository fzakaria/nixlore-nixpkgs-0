From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle{,_7,_8,_9}{,-unwrapped}: remove callPackage from all-packages.nix
Date: Sun, 24 Aug 2025 18:37:45 +0000
Message-ID: <436358.rc2296764618@nixpkgs.nixlore.dev>
In-Reply-To: <436358.rc2296582685@nixpkgs.nixlore.dev>
References: <436358@nixpkgs.nixlore.dev> <436358.rc2296582685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436358#discussion_r2296764618
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradle-unwrapped/package.nix b/pkgs/by-name/gr/gradle-unwrapped/package.nix
> @@ -0,0 +1,5 @@
> +{
> +  gradle_8-unwrapped,
> +  ...
> +}@args:
> +gradle_8-unwrapped.override args

Yeah, it does, but we don't need to do it. This was a little extreme.
