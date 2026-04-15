From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastmcp: 3.2.3 -> 3.2.4
Date: Wed, 15 Apr 2026 16:14:39 +0000
Message-ID: <510339.rc3087848335@nixpkgs.nixlore.dev>
In-Reply-To: <510339.patch.7228a0c5f8a9@nixpkgs.nixlore.dev>
References: <510339@nixpkgs.nixlore.dev> <510339.patch.7228a0c5f8a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510339#discussion_r3087848335
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
> @@ -39,131 +46,149 @@
> [...]
> -    "test_logging_middleware_with_payloads"
> -    "test_structured_logging_middleware_produces_json"
> -
> -    # AssertionError: assert 'INFO' == 'DEBUG'
> -    "test_temporary_settings"
> -
> -    # mcp.shared.exceptions.McpError: Connection closed
> -    "test_log_file_captures_stderr_output_with_path"

most of these tests were all due to the misconfigured PYTHONPATH in the python subprocesses spawned by tests
