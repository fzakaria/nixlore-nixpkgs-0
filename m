From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prose: init at 0.5.0
Date: Wed, 18 Feb 2026 04:32:58 +0000
Message-ID: <491470.rc2820297322@nixpkgs.nixlore.dev>
In-Reply-To: <491470.patch.2a38bf44be4f@nixpkgs.nixlore.dev>
References: <491470@nixpkgs.nixlore.dev> <491470.patch.2a38bf44be4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491470#discussion_r2820297322
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prose/package.nix b/pkgs/by-name/pr/prose/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "prose";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jgdavey";
> +    repo = "prose";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
Prefer `tag` over `rev` for tagged releases
