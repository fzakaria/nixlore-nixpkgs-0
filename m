From: "AlexAntonik" <AlexAntonik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vara: init at 0.1.260926
Date: Fri, 02 Oct 2026 18:12:01 +0000
Message-ID: <569047.rc4168497334@nixpkgs.nixlore.dev>
In-Reply-To: <569047.patch.9db43f8f99b0@nixpkgs.nixlore.dev>
References: <569047@nixpkgs.nixlore.dev> <569047.patch.9db43f8f99b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569047#discussion_r4168497334
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vara/package.nix b/pkgs/by-name/va/vara/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "vara";
> +  version = "0.1.260926";
> +
> +  src = fetchurl {
> +    url = "https://nandakumar.co.in/software/vara/downloads/0.1/vara-0.1.260926.tar.gz";

```suggestion
    url = "https://nandakumar.co.in/software/vara/downloads/0.1/vara-${finalAttrs.version}.tar.gz";
```
