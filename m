From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Thu, 07 May 2026 15:46:56 +0000
Message-ID: <514876.rc3202782800@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.9154ee9bcc56@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.9154ee9bcc56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3202782800
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cohomcalg/package.nix b/pkgs/by-name/co/cohomcalg/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "cohomcalg";
> +  version = "0.32";
> +
> +  src = fetchFromGitHub {
> +    owner = "BenjaminJurke";
> +    repo = "cohomCalg";
> +    rev = "refs/tags/v${finalAttrs.version}";

```suggestion
    rev = "v${finalAttrs.version}";
```
nitpick
