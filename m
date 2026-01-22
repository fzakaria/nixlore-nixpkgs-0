From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] applewin: init at 1.30.21.0.b
Date: Thu, 22 Jan 2026 18:35:44 +0000
Message-ID: <482284.rc2718123284@nixpkgs.nixlore.dev>
In-Reply-To: <482284.patch.7ebf00d0d7f6@nixpkgs.nixlore.dev>
References: <482284@nixpkgs.nixlore.dev> <482284.patch.7ebf00d0d7f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482284#discussion_r2718123284
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/applewin/package.nix b/pkgs/by-name/ap/applewin/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "applewin";
> +  version = "1.30.21.0.b";
> +
> +  src = fetchFromGitHub {
> +    owner = "audetto";
> +    repo = "AppleWin";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
