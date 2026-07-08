From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] leetcode-cli: bump, modernize, adopt
Date: Wed, 08 Jul 2026 18:56:50 +0000
Message-ID: <538915.rc3546541800@nixpkgs.nixlore.dev>
In-Reply-To: <538915.rc3546515359@nixpkgs.nixlore.dev>
References: <538915@nixpkgs.nixlore.dev> <538915.rc3546515359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538915#discussion_r3546541800
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leetcode-cli/package.nix b/pkgs/by-name/le/leetcode-cli/package.nix
> @@ -14,14 +14,16 @@
> [...]
>    pname = "leetcode-cli";
> -  version = "0.5.0";
> +  version = "0.5.4";
>  
> -  src = fetchCrate {
> -    inherit (finalAttrs) pname version;
> -    hash = "sha256-EafEz5MhY9f56N1LCPaW+ktYrV01r9vHCbublDnfAKg=";
> +  src = fetchFromGitHub {

GitHub is more common and fetching directly from source is encouraged in Nixpkgs these days
