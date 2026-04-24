From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exa-py: init at 2.12.0-unstable-2026-04-15
Date: Fri, 24 Apr 2026 15:19:00 +0000
Message-ID: <511210.rc3138645408@nixpkgs.nixlore.dev>
In-Reply-To: <511210.rc3137322039@nixpkgs.nixlore.dev>
References: <511210@nixpkgs.nixlore.dev> <511210.rc3137322039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511210#discussion_r3138645408
X-GitHub-Login: ethancedwards8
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

The tags don't exist upstream. There are pypi releases for the version, but they don't include the tests. Hence my predicament lol.
