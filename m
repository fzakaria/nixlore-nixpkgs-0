From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle{,_7,_8,_9}{,-unwrapped}: remove callPackage from all-packages.nix
Date: Sun, 24 Aug 2025 09:32:35 +0000
Message-ID: <436358.rc2296587459@nixpkgs.nixlore.dev>
In-Reply-To: <436358.rc2296582685@nixpkgs.nixlore.dev>
References: <436358@nixpkgs.nixlore.dev> <436358.rc2296582685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436358#discussion_r2296587459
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

Yeah, I think there's probably a way to do this in all-packages, kind of like you mentioned in #421047...
