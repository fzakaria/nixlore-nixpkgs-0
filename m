From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] odmpy: init at 0.8.1, python3.pkgs.iso639-lang: init at 2.6.3
Date: Wed, 12 Nov 2025 08:07:35 +0000
Message-ID: <460870.rc2517315115@nixpkgs.nixlore.dev>
In-Reply-To: <460870.patch.e036c2c76ac7@nixpkgs.nixlore.dev>
References: <460870@nixpkgs.nixlore.dev> <460870.patch.e036c2c76ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460870#discussion_r2517315115
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odmpy/package.nix b/pkgs/by-name/od/odmpy/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  pname = "odmpy";
> +  version = "0.8.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ping";
> +    repo = "odmpy";
> +    rev = version;

```suggestion
    tag = version;
```
