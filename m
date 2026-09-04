From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skggm: init at 0.2.8-unstable-2025-06-14
Date: Fri, 04 Sep 2026 20:28:48 +0000
Message-ID: <559907.rc3937684505@nixpkgs.nixlore.dev>
In-Reply-To: <559907.patch.354437665531@nixpkgs.nixlore.dev>
References: <559907@nixpkgs.nixlore.dev> <559907.patch.354437665531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559907#discussion_r3937684505
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skggm/default.nix b/pkgs/development/python-modules/skggm/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +
> +    export PYTHONPATH="$testRoot:$PYTHONPATH"
> +    cd "$testRoot"
> +  '';
> +
> +  enabledTests = [
> +    "tests"
> +    "profiling-tests"

Are those like benchmark tests and use a bunch of CPU?
