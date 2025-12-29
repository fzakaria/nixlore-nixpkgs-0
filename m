From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kustomize-lint: init at 1.0.0
Date: Mon, 29 Dec 2025 22:32:52 +0000
Message-ID: <475092.rc2651881770@nixpkgs.nixlore.dev>
In-Reply-To: <475092.patch.cd55958f8307@nixpkgs.nixlore.dev>
References: <475092@nixpkgs.nixlore.dev> <475092.patch.cd55958f8307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475092#discussion_r2651881770
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kustomize-lint/package.nix b/pkgs/by-name/ku/kustomize-lint/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +buildGoModule rec {
> +  pname = "kustomize-lint";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "groq";
> +    repo = "kustomize-lint";
> +    rev = "v${version}";

`tag` is preferred [Nixpkgs Reference](https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub)

```suggestion
    tag = "v${version}";
```
