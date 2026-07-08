From: "Congee" <Congee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] leetcode-cli: bump, modernize, adopt
Date: Wed, 08 Jul 2026 19:10:45 +0000
Message-ID: <538915.rc3546624101@nixpkgs.nixlore.dev>
In-Reply-To: <538915.rc3546515359@nixpkgs.nixlore.dev>
References: <538915@nixpkgs.nixlore.dev> <538915.rc3546515359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538915#discussion_r3546624101
X-GitHub-Login: Congee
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

https://github.com/NixOS/nixpkgs/pull/537896 likely goes out first. You may need to rebase this PR and I'll help as soon as I can
