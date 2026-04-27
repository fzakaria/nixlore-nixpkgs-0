From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpmml-evaluator: init at 1.7.7
Date: Mon, 27 Apr 2026 09:20:54 +0000
Message-ID: <507555.rc3146189411@nixpkgs.nixlore.dev>
In-Reply-To: <507555.patch.5a78b0a09238@nixpkgs.nixlore.dev>
References: <507555@nixpkgs.nixlore.dev> <507555.patch.5a78b0a09238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507555#discussion_r3146189411
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jp/jpmml-evaluator/package.nix b/pkgs/by-name/jp/jpmml-evaluator/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  inherit pname version;
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "jpmml";
> +    repo = "jpmml-evaluator";
> +    rev = version;

```suggestion
    tag = version;
```
nit, feel free to disregard
