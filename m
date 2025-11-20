From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlogue: init at 0.3.0
Date: Thu, 20 Nov 2025 14:33:03 +0000
Message-ID: <463356.rc2546296181@nixpkgs.nixlore.dev>
In-Reply-To: <463356.patch.3d7eae5f0f5e@nixpkgs.nixlore.dev>
References: <463356@nixpkgs.nixlore.dev> <463356.patch.3d7eae5f0f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463356#discussion_r2546296181
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlogue/package.nix b/pkgs/by-name/gi/gitlogue/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pname = "gitlogue";
> +  version = "0.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "unhappychoice";
> +    repo = "gitlogue";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-IKCjv33I6bM5PSp1IBXEArHgNF1hV9J+Zko0uV2OPZA=";

```suggestion
    tag = "v${finalAttrs.version}";
    hash = "sha256-IKCjv33I6bM5PSp1IBXEArHgNF1hV9J+Zko0uV2OPZA=";
```
