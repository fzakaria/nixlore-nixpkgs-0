From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.markovify: init at 0.9.4
Date: Mon, 28 Sep 2026 15:21:46 +0000
Message-ID: <567534.rc4123929545@nixpkgs.nixlore.dev>
In-Reply-To: <567534.patch.4a8fee2a21e5@nixpkgs.nixlore.dev>
References: <567534@nixpkgs.nixlore.dev> <567534.patch.4a8fee2a21e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567534#discussion_r4123929545
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markovify/default.nix b/pkgs/development/python-modules/markovify/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    hash = "sha256-FXsEdazx72K/ZC/14bN0SgeL+eTvuEZKfPe9lBOFSuI=";
> +  };
> +
> +  # specific to buildPythonPackage, see its reference
> +  pyproject = true;
> +  build-system = [
> +    setuptools
> +    wheel

```suggestion
```

not needed
