From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfreebuds: init at 0.17.1
Date: Sun, 27 Jul 2025 08:00:54 +0000
Message-ID: <428681.rc2233843610@nixpkgs.nixlore.dev>
In-Reply-To: <428681@nixpkgs.nixlore.dev>
References: <428681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428681#discussion_r2233843610
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-freebuds/package.nix b/pkgs/by-name/op/open-freebuds/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "melianmiko";
> +    repo = "OpenFreebuds";
> +    tag = "v${version}";
> +    hash = "sha256-y89BTKk14P/2kkYo63i9HgAdenzCVVnNArDsTmo4bPU=";
> +  };
> +
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
