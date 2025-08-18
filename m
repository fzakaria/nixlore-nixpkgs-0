From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnsh: init at 0.1.5
Date: Mon, 18 Aug 2025 15:07:15 +0000
Message-ID: <430126.rc2282685707@nixpkgs.nixlore.dev>
In-Reply-To: <430126.patch.40a1c2ea56bc@nixpkgs.nixlore.dev>
References: <430126@nixpkgs.nixlore.dev> <430126.patch.40a1c2ea56bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430126#discussion_r2282685707
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rn/rnsh/package.nix b/pkgs/by-name/rn/rnsh/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "acehoss";
> +    repo = pname;
> +    tag = "release/v${version}";
> +    hash = "sha256-Dog5InfCRCxqe9pXpCAPdqGbEz2SvNOGq4BvR8oM05o=";
> +  };
> +
> +  doCheck = true;

```suggestion
```

default in python builds. Configure `nativeCheckInputs = [ pytestCheckHook ]` instead.
