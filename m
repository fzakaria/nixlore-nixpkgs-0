From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-mono: Use installFonts hook
Date: Tue, 01 Sep 2026 18:31:05 +0000
Message-ID: <558855.rc3907140333@nixpkgs.nixlore.dev>
In-Reply-To: <558855.patch.3bd263d45c39@nixpkgs.nixlore.dev>
References: <558855@nixpkgs.nixlore.dev> <558855.patch.3bd263d45c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558855#discussion_r3907140333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetbrains-mono/package.nix b/pkgs/by-name/je/jetbrains-mono/package.nix
> @@ -2,25 +2,26 @@
> [...]
>    pname = "jetbrains-mono";
>    version = "2.304";
>  
>    src = fetchFromGitHub {
>      owner = "jetbrains";
>      repo = "jetbrainsmono";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
