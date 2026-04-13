From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mavproxy: Fix usage
Date: Mon, 13 Apr 2026 11:59:13 +0000
Message-ID: <509509.rc3072816091@nixpkgs.nixlore.dev>
In-Reply-To: <509509.rc3072787334@nixpkgs.nixlore.dev>
References: <509509@nixpkgs.nixlore.dev> <509509.rc3072787334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509509#discussion_r3072816091
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/mavproxy/default.nix b/pkgs/applications/science/robotics/mavproxy/default.nix
> @@ -36,6 +40,7 @@ buildPythonApplication rec {
>      pyserial
>      setuptools
>      wxpython
> +    pynmeagps

Oh also, setuptools should probably be in `build-system`, not `propagatedBuildInputs` / `dependencies`.
