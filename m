From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {python3Packages.,}monosat: modernize
Date: Mon, 04 Aug 2025 20:00:06 +0000
Message-ID: <426471.rc2252459610@nixpkgs.nixlore.dev>
In-Reply-To: <426471.patch.b974faef7c98@nixpkgs.nixlore.dev>
References: <426471@nixpkgs.nixlore.dev> <426471.patch.b974faef7c98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426471#discussion_r2252459610
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monosat/package.nix b/pkgs/by-name/mo/monosat/package.nix
> @@ -14,18 +14,14 @@
> [...]
> +  version = "1.8.0";
>  
>    src = fetchFromGitHub {
>      owner = "sambayless";
>      repo = "monosat";
> -    inherit rev sha256;
> +    tag = version;
> +    sha256 = "0q3a8x3iih25xkp2bm842sm2hxlb8hxlls4qmvj7vzwrh4lvsl7b";

We might want to use SRI hash here
