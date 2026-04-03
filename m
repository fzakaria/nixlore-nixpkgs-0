From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.7.11 -> 2.8.4
Date: Fri, 03 Apr 2026 19:09:40 +0000
Message-ID: <503933.rc3034037694@nixpkgs.nixlore.dev>
In-Reply-To: <503933.patch.0732ea4fd6a1@nixpkgs.nixlore.dev>
References: <503933@nixpkgs.nixlore.dev> <503933.patch.0732ea4fd6a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503933#discussion_r3034037694
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -185,19 +179,29 @@ python.pkgs.buildPythonApplication rec {
> [...]
>      # no multicast support in build sandbox:
>      # "OSError: [Errno 19] No such device"
> -    "tests/providers/jellyfin/test_init.py::test_initial_sync"
> -    "tests/core/test_server_base.py::test_start_and_stop_server"
> +    "tests/core/test_genres.py"
>      "tests/core/test_server_base.py::test_events"
> +    "tests/core/test_server_base.py::test_start_and_stop_server"
> +    "tests/providers/jellyfin/test_init.py::test_initial_sync"

```suggestion
```
