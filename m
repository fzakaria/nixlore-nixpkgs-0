From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fileseq: init at 3.4.1
Date: Sat, 29 Aug 2026 20:35:38 +0000
Message-ID: <557607.rc3887618330@nixpkgs.nixlore.dev>
In-Reply-To: <557607.patch.b4d3b2bc7ca6@nixpkgs.nixlore.dev>
References: <557607@nixpkgs.nixlore.dev> <557607.patch.b4d3b2bc7ca6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557607#discussion_r3887618330
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fileseq/default.nix b/pkgs/development/python-modules/fileseq/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "fileseq" ];
> +
> +  meta = {
> +    description = "A Python library for parsing frame ranges";

```suggestion
    description = "Python library for parsing frame ranges";
```

See https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
