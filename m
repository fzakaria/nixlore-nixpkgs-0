From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectralsuite: init at 2.2.0
Date: Fri, 21 Nov 2025 09:58:20 +0000
Message-ID: <463653.rc2549191444@nixpkgs.nixlore.dev>
In-Reply-To: <463653.patch.a778ae832ea1@nixpkgs.nixlore.dev>
References: <463653@nixpkgs.nixlore.dev> <463653.patch.a778ae832ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463653#discussion_r2549191444
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spectralsuite/package.nix b/pkgs/by-name/sp/spectralsuite/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "SpectralSuite";
> +  version = "2.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "andrewreeman";
> +    repo = "SpectralSuite";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
