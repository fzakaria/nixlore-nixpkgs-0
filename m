From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Sun, 14 Sep 2025 19:41:10 +0000
Message-ID: <440052.rc2347528821@nixpkgs.nixlore.dev>
In-Reply-To: <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2347528821
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concourse/package.nix b/pkgs/by-name/co/concourse/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    hash = "sha256-Q+j41QhhibyE+a7iOgMKm2SeXhNV8ek97P014Wje9NQ=";
> +  };
> +  executable = callPackage ./executable.nix { inherit src version; };
> +  resource-types = callPackage ./resource-types.nix { inherit version; };
> +  init = callPackage ./init.nix { inherit src version; };
> +  updateScript = callPackage ./update-script.nix { inherit version; };
> +in
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation {
```
