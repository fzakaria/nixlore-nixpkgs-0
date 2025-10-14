From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lctime: init at 0.0.26
Date: Tue, 14 Oct 2025 09:36:58 +0000
Message-ID: <437210.rc2428530882@nixpkgs.nixlore.dev>
In-Reply-To: <437210.rc2428480861@nixpkgs.nixlore.dev>
References: <437210@nixpkgs.nixlore.dev> <437210.rc2428480861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437210#discussion_r2428530882
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lc/lctime/package.nix b/pkgs/by-name/lc/lctime/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +    # causes python to abort
> +    "src/lctime/characterization/test_ngspice_subprocess.py::test_simple_simulation"
> +    # broken pipe
> +    "src/lctime/characterization/test_ngspice_subprocess.py::test_interactive_subprocess"
> +  ];
> +
> +  pytestFlags = [
> +    "--verbose"

I've used it to debug, but forgot it afterwards. I'll remove it, shortly.
