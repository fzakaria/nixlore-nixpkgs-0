From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kb-python: init at 0.30.1
Date: Thu, 28 Aug 2025 20:42:29 +0000
Message-ID: <438016.rc2308500955@nixpkgs.nixlore.dev>
In-Reply-To: <438016.patch.799ffd88780a@nixpkgs.nixlore.dev>
References: <438016@nixpkgs.nixlore.dev> <438016.patch.799ffd88780a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438016#discussion_r2308500955
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyseq-align/default.nix b/pkgs/development/python-modules/pyseq-align/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "pyseq-align";
> +  version = "1.0.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Lioscro";
> +    repo = "pyseq-align";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
