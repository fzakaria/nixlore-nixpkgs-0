From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jack-client: init at 0.5.5
Date: Sat, 20 Jun 2026 08:52:23 +0000
Message-ID: <533115.rc3445714600@nixpkgs.nixlore.dev>
In-Reply-To: <533115.patch.78cde7e5e28f@nixpkgs.nixlore.dev>
References: <533115@nixpkgs.nixlore.dev> <533115.patch.78cde7e5e28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533115#discussion_r3445714600
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jack-client/default.nix b/pkgs/development/python-modules/jack-client/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  pname = "jack-client";
> +  version = "0.5.5";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.7";
> +
> +  # Sources are also available here:
> +  # https://github.com/spatialaudio/jackclient-python/

In that case, please fetch the source from GitHub. This makes inspecting upstream diffs easier and could also allow us to run tests via [`pytestCheckHook`](https://nixos.org/manual/nixpkgs/unstable/#using-pytestcheckhook). (I'm seeing a `pytest.ini` upstream.)
