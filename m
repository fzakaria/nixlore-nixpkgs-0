From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nvbroadcast: init at 1.5.2
Date: Sat, 25 Jul 2026 12:15:44 +0000
Message-ID: <538136.rc3650148692@nixpkgs.nixlore.dev>
In-Reply-To: <538136.patch.d99e6ace43c2@nixpkgs.nixlore.dev>
References: <538136@nixpkgs.nixlore.dev> <538136.patch.d99e6ace43c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538136#discussion_r3650148692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/audiolab/default.nix b/pkgs/development/python-modules/audiolab/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +buildPythonPackage {
> +  pname = "audiolab";
> +  version = "0.5.1";
> +  format = "wheel";
> +
> +  src = fetchurl {
> +    url = "https://files.pythonhosted.org/packages/4e/4f/e80942de3c6f4338334473fe9d5cf19a07eee967306524fc9708b2336bb2/audiolab-0.5.1-py3-none-any.whl";

Why not build from source?
