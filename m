From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lspx: init at 0.3.1
Date: Wed, 23 Jul 2025 19:34:09 +0000
Message-ID: <427318.rc2226468407@nixpkgs.nixlore.dev>
In-Reply-To: <427318.patch.5d61fe121e91@nixpkgs.nixlore.dev>
References: <427318@nixpkgs.nixlore.dev> <427318.patch.5d61fe121e91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427318#discussion_r2226468407
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lspx/package.nix b/pkgs/by-name/ls/lspx/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "lspx";
> +  version = "0.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "thefrontside";
> +    repo = "lspx";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
