From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-iam-language-server: init at 0.0.38
Date: Thu, 18 Jun 2026 22:16:04 +0000
Message-ID: <530479.rc3439182468@nixpkgs.nixlore.dev>
In-Reply-To: <530479.patch.31487329adaa@nixpkgs.nixlore.dev>
References: <530479@nixpkgs.nixlore.dev> <530479.patch.31487329adaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530479#discussion_r3439182468
X-GitHub-Login: lafrenierejm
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

Since you're pushing tags upstream, we can use `tag` here for a slightly more efficient download from GitHub.


```suggestion
    tag = "v${version}";
```
