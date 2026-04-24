From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exa-py: init at 2.12.0-unstable-2026-04-15
Date: Fri, 24 Apr 2026 11:18:47 +0000
Message-ID: <511210.rc3137322039@nixpkgs.nixlore.dev>
In-Reply-To: <511210.patch.63be4e56ff35@nixpkgs.nixlore.dev>
References: <511210@nixpkgs.nixlore.dev> <511210.patch.63be4e56ff35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511210#discussion_r3137322039
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/exa-py/default.nix b/pkgs/development/python-modules/exa-py/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "exa-py";
> +  version = "2.12.0-unstable-2026-04-15";
> +  pyproject = true;
> +
> +  # pypi doesn't include tests

FYI: fetching from github is the preferred method anyway. No need to add a comment in this case :)
