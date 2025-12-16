From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ratarmount: 1.1.2 -> 1.2.1
Date: Tue, 16 Dec 2025 15:40:08 +0000
Message-ID: <453694.rc2623801532@nixpkgs.nixlore.dev>
In-Reply-To: <453694.patch.01a07e38ba73@nixpkgs.nixlore.dev>
References: <453694@nixpkgs.nixlore.dev> <453694.patch.01a07e38ba73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453694#discussion_r2623801532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mfusepy/default.nix b/pkgs/development/python-modules/mfusepy/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mxmlnkn";
> +    repo = "mfusepy";
> +    tag = "v${version}";
> +    hash = "sha256-a0F8zcPfKwkYgbXMrLZZ3+kkMfn+ohqoBFa98yNr8uE=";
> +  };
> +
> +  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''

```suggestion
  postPatch = ''
```
