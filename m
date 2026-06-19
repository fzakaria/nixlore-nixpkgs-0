From: "mbarneyjr" <mbarneyjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-iam-language-server: init at 0.0.38
Date: Fri, 19 Jun 2026 03:05:59 +0000
Message-ID: <530479.rc3440051201@nixpkgs.nixlore.dev>
In-Reply-To: <530479.rc3439182468@nixpkgs.nixlore.dev>
References: <530479@nixpkgs.nixlore.dev> <530479.rc3439182468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530479#discussion_r3440051201
X-GitHub-Login: mbarneyjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-iam-language-server/package.nix b/pkgs/by-name/aw/aws-iam-language-server/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +buildNpmPackage rec {
> +  pname = "aws-iam-language-server";
> +  version = "0.0.33";
> +  src = fetchFromGitHub {
> +    owner = "mbarneyjr";
> +    repo = "aws-iam-language-server";
> +    rev = "v${version}";

Updated to use `tag`, thank you!
