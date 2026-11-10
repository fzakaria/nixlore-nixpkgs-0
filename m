From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.{choreographer,kaleido,plotly}: updates
Date: Tue, 10 Nov 2026 19:22:14 +0000
Message-ID: <575385.rc4529443957@nixpkgs.nixlore.dev>
In-Reply-To: <575385.rc4309415918@nixpkgs.nixlore.dev>
References: <575385@nixpkgs.nixlore.dev> <575385.rc4309415918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385#discussion_r4529443957
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaleido/default.nix b/pkgs/development/python-modules/kaleido/default.nix
> @@ -1,104 +1,129 @@
> [...]
> +      --replace-fail 'dynamic = ["version"]' "version = \"${finalAttrs.version}\""
> +  '';
> +
> +  build-system = [ setuptools_80 ]; # requires `packaging`
> +
> +  dependencies = [
> +    choreographer
> +    chromium

Actually, it looks like `cef-binary` can be used with a couple of small patches to kaleido, which is better because CfT is unfree but CEF is free.
