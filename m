From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fx-sh: init at 0.0.16
Date: Fri, 21 Aug 2026 17:34:05 +0000
Message-ID: <554712.rc3832349340@nixpkgs.nixlore.dev>
In-Reply-To: <554712.patch.6fb5ec6d6c84@nixpkgs.nixlore.dev>
References: <554712@nixpkgs.nixlore.dev> <554712.patch.6fb5ec6d6c84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554712#discussion_r3832349340
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fx/fx-sh/package.nix b/pkgs/by-name/fx/fx-sh/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "fx-sh";
> +  version = "0.0.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "vercel-labs";
> +    repo = "fx";
> +    rev = "d8db856b4c041f69aae436a98b1aa92649bac09c";

```suggestion
    tag = "v${finalAttrs.version}";
```
