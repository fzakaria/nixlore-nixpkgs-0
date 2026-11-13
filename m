From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nvbroadcast: init at 1.5.2
Date: Fri, 13 Nov 2026 17:15:45 +0000
Message-ID: <538136.rc4566383957@nixpkgs.nixlore.dev>
In-Reply-To: <538136.patch.c96edb1803c6@nixpkgs.nixlore.dev>
References: <538136@nixpkgs.nixlore.dev> <538136.patch.c96edb1803c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538136#discussion_r4566383957
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mediapipe/default.nix b/pkgs/development/python-modules/mediapipe/default.nix
> @@ -0,0 +1,245 @@
> [...]
> +}:
> +
> +let
> +  pname = "mediapipe";
> +  version = "1.0.1";
> +  # MediaPipe 1.0.1 only ships hermetic dependency locks through Python 3.12.
> +  # PYTHON_BIN_PATH still selects the interpreter and ABI used for the wheel.
> +  hermeticPythonVersion = "3.12";

We default to 3.14...
