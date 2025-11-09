From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.curl-cffi: pin python-websockets at 12.0 and disable problematic tests
Date: Sun, 09 Nov 2025 20:51:45 +0000
Message-ID: <458241.rc2508318422@nixpkgs.nixlore.dev>
In-Reply-To: <458241.rc2508298749@nixpkgs.nixlore.dev>
References: <458241@nixpkgs.nixlore.dev> <458241.rc2508298749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458241#discussion_r2508318422
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/curl-cffi/default.nix b/pkgs/development/python-modules/curl-cffi/default.nix
> @@ -91,8 +106,14 @@ buildPythonPackage rec {
>      "test_update_params"
>      # tests access network
>      "test_add_handle"
> +    "test_async"

Done. I've gotten pushback from other reviewers for disabling a single test with a path like this; it sounds like a candidate for the new review guidelines.
