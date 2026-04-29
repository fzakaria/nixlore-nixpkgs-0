From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-cloudformation-languageserver: init at 1.12.0
Date: Wed, 29 Apr 2026 00:15:17 +0000
Message-ID: <489310.rc3157948801@nixpkgs.nixlore.dev>
In-Reply-To: <489310.patch.2ada621d7df7@nixpkgs.nixlore.dev>
References: <489310@nixpkgs.nixlore.dev> <489310.patch.2ada621d7df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489310#discussion_r3157948801
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-cloudformation-languageserver/package.nix b/pkgs/by-name/aw/aws-cloudformation-languageserver/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +buildNpmPackage rec {
> +  pname = "aws-cloudformation-languageserver";
> +  version = "1.4.0";
> +  src = fetchFromGitHub {
> +    owner = "aws-cloudformation";
> +    repo = "cloudformation-languageserver";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
