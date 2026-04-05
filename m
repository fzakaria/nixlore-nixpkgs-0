From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlctl: init at 0.1.5
Date: Sun, 05 Apr 2026 17:56:20 +0000
Message-ID: <506913.rc3037160542@nixpkgs.nixlore.dev>
In-Reply-To: <506913.patch.44fa3d50ab37@nixpkgs.nixlore.dev>
References: <506913@nixpkgs.nixlore.dev> <506913.patch.44fa3d50ab37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506913#discussion_r3037160542
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wlctl/package.nix b/pkgs/by-name/wl/wlctl/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "wlctl";
> +  version = "0.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "aashish-thapa";
> +    repo = "wlctl";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
