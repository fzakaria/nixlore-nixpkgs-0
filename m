From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tocaia: init at 0.9.0
Date: Thu, 16 Oct 2025 11:22:10 +0000
Message-ID: <452481.rc2435536096@nixpkgs.nixlore.dev>
In-Reply-To: <452481.patch.530f37a642d2@nixpkgs.nixlore.dev>
References: <452481@nixpkgs.nixlore.dev> <452481.patch.530f37a642d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452481#discussion_r2435536096
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tocaia/package.nix b/pkgs/by-name/to/tocaia/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "tocaia";
> +  version = "0.9.0";
> +
> +  src = fetchgit {
> +    url = "https://github.com/manipuladordedados/tocaia.git";
> +    rev = "refs/tags/${version}";
> +    sha256 = "sha256-Np+Awn5KGoAbeoUEkcAeVwnNCqI2Iy+19Zj1RkNfgXU=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "manipuladordedados";
    repo = "tocaia";
    tag = finalAttrs.version;
    hash = "<TO_FILL>";
  };
```
