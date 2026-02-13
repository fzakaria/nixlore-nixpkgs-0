From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ladybugdb, python3Packages.real-ladybug: init at 0.14.1
Date: Fri, 13 Feb 2026 23:01:02 +0000
Message-ID: <484447.rc2806431525@nixpkgs.nixlore.dev>
In-Reply-To: <484447.rc2805683043@nixpkgs.nixlore.dev>
References: <484447@nixpkgs.nixlore.dev> <484447.rc2805683043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484447#discussion_r2806431525
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/real-ladybug/default.nix b/pkgs/development/python-modules/real-ladybug/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +    "test/test_issue.py"
> +    "test/test_networkx.py"
> +    "test/test_parameter.py"
> +    "test/test_prepared_statement.py"
> +    "test/test_query_result.py"
> +    "test/test_timeout.py"
> +    "test/test_udf.py"
> +    # Tests requiring optional dependencies (pandas, polars, pyarrow, torch)

Don't worry about it being heavy. Make them all work.
