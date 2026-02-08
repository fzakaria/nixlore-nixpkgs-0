From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] objection: init at 1.12.3
Date: Sun, 08 Feb 2026 05:29:09 +0000
Message-ID: <436279.rc2778598683@nixpkgs.nixlore.dev>
In-Reply-To: <436279.patch.0d0230faad1c@nixpkgs.nixlore.dev>
References: <436279@nixpkgs.nixlore.dev> <436279.patch.0d0230faad1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436279#discussion_r2778598683
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objection/package.nix b/pkgs/by-name/ob/objection/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  pname = "objection";
> +  version = "1.11.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-HhZ+FXlyC2ijvMMM9F5iv5i6OUIwfMTN9OQgHzkguHo==";
> +  };

Is there any reason to fetch these from PyPI instead of from repo?

[Contributing](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-contributing)
> It's generally preferable to fetch src directly from the repo and not from PyPI. Use fetchPypi when there's a clear technical reason to do so.
