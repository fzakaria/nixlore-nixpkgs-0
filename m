From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yashiki: init at 0.14.0
Date: Fri, 05 Jun 2026 04:55:42 +0000
Message-ID: <528221.rc3360452855@nixpkgs.nixlore.dev>
In-Reply-To: <528221.patch.23fe2ffa3f84@nixpkgs.nixlore.dev>
References: <528221@nixpkgs.nixlore.dev> <528221.patch.23fe2ffa3f84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528221#discussion_r3360452855
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yashiki/package.nix b/pkgs/by-name/ya/yashiki/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "yashiki";
> +  version = "0.14.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "typester";
> +    repo = "yashiki";
> +    rev = "yashiki-v${finalAttrs.version}";

```suggestion
    tag = "yashiki-v${finalAttrs.version}";
```
