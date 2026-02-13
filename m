From: "hamidr" <hamidr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ladybugdb, python3Packages.real-ladybug: init at 0.14.1
Date: Fri, 13 Feb 2026 21:52:37 +0000
Message-ID: <484447.rc2806259330@nixpkgs.nixlore.dev>
In-Reply-To: <484447.rc2805701947@nixpkgs.nixlore.dev>
References: <484447@nixpkgs.nixlore.dev> <484447.rc2805701947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484447#discussion_r2806259330
X-GitHub-Login: hamidr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/real-ladybug/default.nix b/pkgs/development/python-modules/real-ladybug/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  pytestFlagsArray = [
> +    "test/"
> +    # Subprocess tests spawn new processes where build_dir may not resolve
> +    "--deselect=test/test_database.py::test_database_close"
> +    "--deselect=test/test_database.py::test_database_context_manager"

Done — moved to `disabledTests`.
