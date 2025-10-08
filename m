From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turingplus: init at 6.2.1, opentxl: init at 11.3.7
Date: Wed, 08 Oct 2025 06:17:51 +0000
Message-ID: <446211.rc2412668904@nixpkgs.nixlore.dev>
In-Reply-To: <446211.patch.44a381cc22f0@nixpkgs.nixlore.dev>
References: <446211@nixpkgs.nixlore.dev> <446211.patch.44a381cc22f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446211#discussion_r2412668904
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turingplus/bootstrap.nix b/pkgs/by-name/tu/turingplus/bootstrap.nix
> @@ -0,0 +1,86 @@
> [...]
> +    runScript = ''${src}/bin/tssl'';
> +  };
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "turingplus-bootstrap";
> +  version = "6.2.1";
> +
> +  src = src;

```suggestion
  inherit src;
```
