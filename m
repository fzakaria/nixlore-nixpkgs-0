From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{python-sbom,zipremove}: init; python3Packages.pipdeptree: 4.2.9 -> 4.2.14
Date: Wed, 18 Nov 2026 02:41:54 +0000
Message-ID: <589208.rc4608555973@nixpkgs.nixlore.dev>
In-Reply-To: <589208.patch.6486d590ad3b@nixpkgs.nixlore.dev>
References: <589208@nixpkgs.nixlore.dev> <589208.patch.6486d590ad3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589208#discussion_r4608555973
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-sbom/default.nix b/pkgs/development/python-modules/python-sbom/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +  meta = {
> +    changelog = "https://github.com/tox-dev/python-sbom/releases/tag/${finalAttrs.src.tag}";
> +    description = "SBOMs for Python distributions: write PEP 770 CycloneDX SBOMs into wheels";
> +    homepage = "https://github.com/tox-dev/python-sbom";
> +    license =
> +      with lib.licenses;
> +      AND [
> +        asl20

I'm a little confused about that: https://github.com/tox-dev/python-sbom/blob/main/LICENSE vs https://github.com/tox-dev/python-sbom/blob/main/pyproject.toml#L28
I opened https://github.com/tox-dev/python-sbom/issues/27
