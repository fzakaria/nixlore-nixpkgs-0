From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slixmpp-omemo: init at 2.1.0
Date: Sat, 04 Apr 2026 17:30:35 +0000
Message-ID: <501897.rc3035831396@nixpkgs.nixlore.dev>
In-Reply-To: <501897.patch.8237393b9276@nixpkgs.nixlore.dev>
References: <501897@nixpkgs.nixlore.dev> <501897.patch.8237393b9276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501897#discussion_r3035831396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slixmpp-omemo/default.nix b/pkgs/development/python-modules/slixmpp-omemo/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    typing-extensions
> +  ];
> +
> +  doCheck = true;
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-asyncio
> +    pytest-cov

```suggestion
    pytest-cov-stub
```
