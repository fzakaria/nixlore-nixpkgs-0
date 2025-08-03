From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsstail-py: init at 0.6.0
Date: Sun, 03 Aug 2025 20:56:29 +0000
Message-ID: <430751.rc2250133370@nixpkgs.nixlore.dev>
In-Reply-To: <430751.r3082357116@nixpkgs.nixlore.dev>
References: <430751@nixpkgs.nixlore.dev> <430751.r3082357116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430751#discussion_r2250133370
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rsstail-py/default.nix b/pkgs/development/python-modules/rsstail-py/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    pname = "rsstail";
> +    inherit version;
> +    hash = "sha256-nAqk8qomG02SVq2cbQAO0MidGbxCHCk2kPNB+7YgGOQ=";
> +  };
> +
> +  build-system = [setuptools];
> +
> +  propagatedBuildInputs = [feedparser];

```suggestion
  dependencies = [ feedparser ];
```
