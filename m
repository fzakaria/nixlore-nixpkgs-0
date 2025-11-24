From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prmers: init at 4.15.35-alpha
Date: Mon, 24 Nov 2025 15:22:28 +0000
Message-ID: <464328.rc2556719532@nixpkgs.nixlore.dev>
In-Reply-To: <464328.patch.41f8e4e78d3d@nixpkgs.nixlore.dev>
References: <464328@nixpkgs.nixlore.dev> <464328.patch.41f8e4e78d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464328#discussion_r2556719532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prmers/package.nix b/pkgs/by-name/pr/prmers/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "prmers";
> +  version = "v4.15.35-alpha";
> +
> +  src = fetchFromGitHub {
> +    owner = "cherubrock-seb";
> +    repo = "PrMers";
> +    tag = "${finalAttrs.version}";

```suggestion
  version = "4.15.35-alpha";

  src = fetchFromGitHub {
    owner = "cherubrock-seb";
    repo = "PrMers";
    tag = "v${finalAttrs.version}";
```
