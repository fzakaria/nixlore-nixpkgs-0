From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.primp: mark as broken (requires outdated and unsecure version of boringssl)
Date: Mon, 06 Oct 2025 13:26:52 +0000
Message-ID: <448952.rc2406305192@nixpkgs.nixlore.dev>
In-Reply-To: <448952.rc2405345075@nixpkgs.nixlore.dev>
References: <448952@nixpkgs.nixlore.dev> <448952.rc2405345075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448952#discussion_r2406305192
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/primp/default.nix b/pkgs/development/python-modules/primp/default.nix
> @@ -5,79 +5,11 @@
> [...]
> -
> -      cp -r ../include $dev
> -
> -      runHook postInstall
> -    '';
> -  });
> -  # boring-sys expects the static libraries in build/ instead of lib/
> -  boringssl-wrapper = runCommand "boringssl-wrapper" { } ''

I didn't mean that it would just compile, but it might be worth keeping this code around even if we mark the package broken just in case we need it again in the future.
