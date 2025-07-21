From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pike: init at v8.0.2020
Date: Mon, 21 Jul 2025 21:29:26 +0000
Message-ID: <427071.rc2220388030@nixpkgs.nixlore.dev>
In-Reply-To: <427071.patch.3321f37e3252@nixpkgs.nixlore.dev>
References: <427071@nixpkgs.nixlore.dev> <427071.patch.3321f37e3252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427071#discussion_r2220388030
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pike/package.nix b/pkgs/by-name/pi/pike/package.nix
> @@ -0,0 +1,212 @@
> [...]
> +  pname = "pike";
> +  version = "v8.0.2020";
> +
> +  src = fetchFromGitHub {
> +    owner = "pikelang";
> +    repo = "Pike";
> +    rev = "${finalAttrs.version}";
> +    sha256 = "sha256-VHfMfICtvCHdFTIjiYw9tR5g9KycR7jqdg3wT+T37mA=";

```suggestion
    hash = "sha256-VHfMfICtvCHdFTIjiYw9tR5g9KycR7jqdg3wT+T37mA=";
```
