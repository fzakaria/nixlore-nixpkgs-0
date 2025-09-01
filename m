From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angrr: init at 0.1.1
Date: Mon, 01 Sep 2025 13:05:53 +0000
Message-ID: <439121.rc2313913787@nixpkgs.nixlore.dev>
In-Reply-To: <439121.patch.1b0478e165bf@nixpkgs.nixlore.dev>
References: <439121@nixpkgs.nixlore.dev> <439121.patch.1b0478e165bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439121#discussion_r2313913787
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angrr/package.nix b/pkgs/by-name/an/angrr/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pname = "angrr";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "linyinfeng";
> +    repo = "angrr";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-SL4UBDoD0pvpCKokQvKLAcS9cQJaFiA+IjswFARswdM=";

```suggestion
    hash = "sha256-SL4UBDoD0pvpCKokQvKLAcS9cQJaFiA+IjswFARswdM=";
```
