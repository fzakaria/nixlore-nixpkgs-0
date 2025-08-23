From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ciderpress2: init at 1.1.0
Date: Sat, 23 Aug 2025 17:45:07 +0000
Message-ID: <436246.rc2296241080@nixpkgs.nixlore.dev>
In-Reply-To: <436246.patch.c9882aa83bb0@nixpkgs.nixlore.dev>
References: <436246@nixpkgs.nixlore.dev> <436246.patch.c9882aa83bb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436246#discussion_r2296241080
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/ciderpress2/package.nix b/pkgs/by-name/ci/ciderpress2/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "fadden";
> +    repo = "CiderPress2";
> +    rev = "v${version}";
> +    sha256 = "sha256-nzCuKCntqYVhjSHljPkY5ziAjYH/qGUqukRPrHzhOzo=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "fadden";
    repo = "CiderPress2";
    tag = "v${version}";
    hash = "sha256-nzCuKCntqYVhjSHljPkY5ziAjYH/qGUqukRPrHzhOzo=";
  };
```
