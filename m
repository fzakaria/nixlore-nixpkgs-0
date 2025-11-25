From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scaleway-cli: 2.42.0 -> 2.46.0
Date: Tue, 25 Nov 2025 06:38:34 +0000
Message-ID: <464313.rc2558718833@nixpkgs.nixlore.dev>
In-Reply-To: <464313.patch.4dd90b206aa1@nixpkgs.nixlore.dev>
References: <464313@nixpkgs.nixlore.dev> <464313.patch.4dd90b206aa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464313#discussion_r2558718833
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scaleway-cli/package.nix b/pkgs/by-name/sc/scaleway-cli/package.nix
> @@ -1,69 +1,70 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "scaleway";
>      repo = "scaleway-cli";
> -    rev = "v${version}";
> -    sha256 = "sha256-bLttAE8IXTeIZ70wxBGxwozI2DVrdFnHdrCS3PL9UHA=";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-kmLXChIzz3VRnD6zw0JrPMIRpkVsderd2CC0ytwx47k=";

```suggestion
    hash = "sha256-kmLXChIzz3VRnD6zw0JrPMIRpkVsderd2CC0ytwx47k=";
```
