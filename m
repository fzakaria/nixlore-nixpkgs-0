From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slsk-batchdl: init at 2.4.7
Date: Mon, 28 Jul 2025 22:05:31 +0000
Message-ID: <429199.rc2237944009@nixpkgs.nixlore.dev>
In-Reply-To: <429199.patch.c632f2a28bc2@nixpkgs.nixlore.dev>
References: <429199@nixpkgs.nixlore.dev> <429199.patch.c632f2a28bc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429199#discussion_r2237944009
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slsk-batchdl/package.nix b/pkgs/by-name/sl/slsk-batchdl/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +buildDotnetModule (finalAttrs: {
> +  pname = "slsk-batchdl";
> +  version = "2.4.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "fiso64";
> +    repo = "slsk-batchdl";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
