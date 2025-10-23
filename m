From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antec-flux-pro-display: init at 1.0
Date: Thu, 23 Oct 2025 16:36:21 +0000
Message-ID: <454768.rc2455954820@nixpkgs.nixlore.dev>
In-Reply-To: <454768.patch.447af150ede7@nixpkgs.nixlore.dev>
References: <454768@nixpkgs.nixlore.dev> <454768.patch.447af150ede7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454768#discussion_r2455954820
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antec-flux-pro/package.nix b/pkgs/by-name/an/antec-flux-pro/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "antec-flux-pro";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Reikooters";
> +    repo = "antec-flux-pro-display";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
