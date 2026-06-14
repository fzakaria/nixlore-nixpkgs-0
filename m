From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Sun, 14 Jun 2026 01:01:10 +0000
Message-ID: <523179.rc3408835784@nixpkgs.nixlore.dev>
In-Reply-To: <523179.rc3408636874@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev> <523179.rc3408636874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3408835784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -175,31 +183,57 @@ pythonPackages.buildPythonApplication rec {
> [...]
>      "tests/providers/airplay/test_player.py::test_start_pairing__pin_decision"
> +    # types are wrong, revisit when our fastmcp version is closer to what upstream expects
> +    "tests/providers/fastmcp_server/test_debug_events.py::test_e2e_event_buffer_stats"
> +    "tests/providers/fastmcp_server/test_debug_inspect.py"
> +    "tests/providers/fastmcp_server/test_debug_providers.py::test_list_package_versions_includes_fastmcp"
> +    "tests/providers/fastmcp_server/test_elicitation.py::test_clear_queue_runs_when_user_accepts"
> +    "tests/providers/fastmcp_server/test_elicitation.py::test_remove_from_library_confirms"
> +    "tests/providers/fastmcp_server/test_resources.py"

I just updated it globally as all the tests for the other dependents passed despite the slight restructure.
