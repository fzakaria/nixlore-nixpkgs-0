From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] objection: init at 1.12.3
Date: Sun, 08 Feb 2026 05:31:17 +0000
Message-ID: <436279.rc2778599658@nixpkgs.nixlore.dev>
In-Reply-To: <436279.patch.543ad25765ab@nixpkgs.nixlore.dev>
References: <436279@nixpkgs.nixlore.dev> <436279.patch.543ad25765ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436279#discussion_r2778599658
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/litecli/default.nix b/pkgs/development/python-modules/litecli/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pname = "litecli";
> +  version = "1.12.3";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-3XB8G8BAR6ptuhkW0gS+RwA6o4PPY4u+Dx1wvGVx1oE=";
> +  };

Is there any reason to fetch these from PyPI instead of from repo?

[Contributing](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-contributing)
> It's generally preferable to fetch src directly from the repo and not from PyPI. Use fetchPypi when there's a clear technical reason to do so.
