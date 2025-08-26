From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amd-debug-tools: init at 0.2.8
Date: Tue, 26 Aug 2025 01:22:21 +0000
Message-ID: <436966.rc2299488563@nixpkgs.nixlore.dev>
In-Reply-To: <436966.patch.8151a47a9d9a@nixpkgs.nixlore.dev>
References: <436966@nixpkgs.nixlore.dev> <436966.patch.8151a47a9d9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436966#discussion_r2299488563
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cysystemd/default.nix b/pkgs/development/python-modules/cysystemd/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "cysystemd";
> +  version = version;
> +  format = "pyproject";
> +
> +  src = fetchgit {
> +    url = "https://github.com/mosquito/cysystemd.git";
> +    tag = version;
> +    sha256 = "sha256-xumrQgoKfFeKdRQUIYXXiXEcNd76i4wo/EIDm8BN7oU=";

```suggestion
    hash = "sha256-xumrQgoKfFeKdRQUIYXXiXEcNd76i4wo/EIDm8BN7oU=";
```
