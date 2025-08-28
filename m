From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kb-python: init at 0.30.1
Date: Thu, 28 Aug 2025 20:40:45 +0000
Message-ID: <438016.rc2308497885@nixpkgs.nixlore.dev>
In-Reply-To: <438016.patch.05f4f5c0a91c@nixpkgs.nixlore.dev>
References: <438016@nixpkgs.nixlore.dev> <438016.patch.05f4f5c0a91c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438016#discussion_r2308497885
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ngs-tools/default.nix b/pkgs/development/python-modules/ngs-tools/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pname = "ngs-tools";
> +  version = "1.8.6";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    repo = "ngs-tools";
> +    owner = "Lioscro";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
