From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfctl: init at 0.16.5
Date: Wed, 01 Oct 2025 08:11:37 +0000
Message-ID: <447549.rc2393791220@nixpkgs.nixlore.dev>
In-Reply-To: <447549.patch.483f6dc0d811@nixpkgs.nixlore.dev>
References: <447549@nixpkgs.nixlore.dev> <447549.patch.483f6dc0d811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447549#discussion_r2393791220
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tfctl/package.nix b/pkgs/by-name/tf/tfctl/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  name = "tfctl";
> +  version = "0.15.1";
> +  src = fetchFromGitHub {
> +    owner = "flux-iac";
> +    repo = "tofu-controller";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "rA3HLO4sD8UmcebGGFxyg0zFpDHCzFHjHwMxPw8MiRU=";

```suggestion
    hash = "sha256-rA3HLO4sD8UmcebGGFxyg0zFpDHCzFHjHwMxPw8MiRU=";
```
