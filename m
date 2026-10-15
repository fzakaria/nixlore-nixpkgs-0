From: "korken89" <korken89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wxpython_4_3: init at 4.3.2, kicad: use wxwidgets_3_3
Date: Thu, 15 Oct 2026 16:11:51 +0000
Message-ID: <573953.rc4285427477@nixpkgs.nixlore.dev>
In-Reply-To: <573953.rc4282998000@nixpkgs.nixlore.dev>
References: <573953@nixpkgs.nixlore.dev> <573953.rc4282998000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573953#discussion_r4285427477
X-GitHub-Login: korken89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxpython/4.3.nix b/pkgs/development/python-modules/wxpython/4.3.nix
> @@ -0,0 +1,161 @@
> [...]
> +    in
> +    ''
> +      runHook preCheck
> +
> +      HOME=$(mktemp -d) xvfb-run ${python.interpreter} build.py -v --extra_pytest='${testArguments}' test
> +
> +      runHook postCheck
> +    '';

Removed!
