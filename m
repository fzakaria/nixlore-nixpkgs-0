From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuna-profiler: init at 0.5.11
Date: Wed, 24 Sep 2025 11:12:22 +0000
Message-ID: <445755.rc2375415985@nixpkgs.nixlore.dev>
In-Reply-To: <445755.r3262363674@nixpkgs.nixlore.dev>
References: <445755@nixpkgs.nixlore.dev> <445755.r3262363674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445755#discussion_r2375415985
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tuna/default.nix b/pkgs/development/python-modules/tuna/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  pname = "tuna";
> +  version = "0.5.11";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "nschloe";
> +    repo = "tuna";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```
