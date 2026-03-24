From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cliamp: 1.21.5 -> 1.25.0, add update script
Date: Tue, 24 Mar 2026 07:54:12 +0000
Message-ID: <502915.rc2979688893@nixpkgs.nixlore.dev>
In-Reply-To: <502915.patch.6b830ce0b01d@nixpkgs.nixlore.dev>
References: <502915@nixpkgs.nixlore.dev> <502915.patch.6b830ce0b01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502915#discussion_r2979688893
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliamp/package.nix b/pkgs/by-name/cl/cliamp/package.nix
> @@ -14,13 +15,13 @@
> [...]
> +  version = "1.24.2";
>  
>    src = fetchFromGitHub {
>      owner = "bjarneo";
>      repo = "cliamp";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-xqiFtMw5kFRAnc4CSkc7/RcAejWxlJAoGFkQ2f5Z3bc=";
> +    hash = "sha256-+KwcBS5hzq5nxpVsoR+/p3FwIfRcJ2cCJaerSqr33kU=";

Updated hash for 1.25.0:
```suggestion
    hash = "sha256-SE8uUdA3u+bm3A65J2nMyG+17NCaq5mQgji7eYUQKd8=";
```
