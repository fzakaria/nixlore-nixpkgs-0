From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sheets: init at 0.1.0
Date: Sun, 05 Apr 2026 18:49:29 +0000
Message-ID: <506773.rc3037217074@nixpkgs.nixlore.dev>
In-Reply-To: <506773.patch.4e9180f41db6@nixpkgs.nixlore.dev>
References: <506773@nixpkgs.nixlore.dev> <506773.patch.4e9180f41db6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506773#discussion_r3037217074
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sheets/package.nix b/pkgs/by-name/sh/sheets/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "sheets";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "maaslalani";
> +    repo = "sheets";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
