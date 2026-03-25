From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slixmpp-omemo: init at 2.1.0
Date: Wed, 25 Mar 2026 13:37:41 +0000
Message-ID: <501897.rc2988296696@nixpkgs.nixlore.dev>
In-Reply-To: <501897.patch.8237393b9276@nixpkgs.nixlore.dev>
References: <501897@nixpkgs.nixlore.dev> <501897.patch.8237393b9276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501897#discussion_r2988296696
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slixmpp-omemo/default.nix b/pkgs/development/python-modules/slixmpp-omemo/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    slixmpp
> +    omemo
> +    oldmemo
> +    twomemo
> +    typing-extensions
> +  ];
> +
> +  doCheck = true;

https://github.com/Syndace/slixmpp-omemo/blob/fb3f714177bdc12c5de2082dce223d4b88c08493/pyproject.toml#L59-L63

```suggestion
  doCheck = true;

  nativeCheckInputs = [
    pytestCheckHook
    pytest-asyncio
    pytest-cov
  ];
```
