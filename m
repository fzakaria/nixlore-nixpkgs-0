From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ib-async: init at 2.1.0, aeventkit: init at 2.1.0
Date: Tue, 25 Aug 2026 23:53:27 +0000
Message-ID: <554478.rc3858520307@nixpkgs.nixlore.dev>
In-Reply-To: <554478.rc3858235114@nixpkgs.nixlore.dev>
References: <554478@nixpkgs.nixlore.dev> <554478.rc3858235114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554478#discussion_r3858520307
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ib-async/default.nix b/pkgs/development/python-modules/ib-async/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    src = fetchPypi {
> +      inherit (finalAttrs) pname version;
> +      hash = "sha256-3jnCyl3HsDRPLrqG9J1hQBnSnwYPxOvIpBeJamILVqc=";
> +    };
> +    pyproject = true;
> +    build-system = [ setuptools ];
> +  });
> +in

@SuperSandro2000 not sure I get this one, how would you fix the build here?
I've [asked](https://github.com/ib-api-reloaded/ib_async/issues/209#issuecomment-5347742906) ib_async maintainers to hotfix and remove the pin, but that's not merged yet. I can monitor and remove the pin as soon as they do
