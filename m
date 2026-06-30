From: "mcbarton" <mcbarton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus-cpp: init at 0.10.0
Date: Tue, 30 Jun 2026 22:02:02 +0000
Message-ID: <537184.rc3502081055@nixpkgs.nixlore.dev>
In-Reply-To: <537184.patch.f245dd649174@nixpkgs.nixlore.dev>
References: <537184@nixpkgs.nixlore.dev> <537184.patch.f245dd649174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537184#discussion_r3502081055
X-GitHub-Login: mcbarton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cpp/xeus-cpp.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cpp/xeus-cpp.nix
> @@ -0,0 +1,184 @@
> [...]
> +
> +  passthru = {
> +    inherit backend;
> +    flags = interpreterArgs;
> +  };
> +
> +  meta = {
> +    description = "Jupyter kernel for C++ based on clang-repl/Cling via CppInterOp (${backend} backend)";

It should be noted that although cppinterop can be built with cling, CppInterOp with this backend has not been tested with xeus-cpp (at least to the best of my knowledge). xeus-cpp where CppInterOp has the cling backend may not be as functional (you will see several tests skipped on CppInterOps main for Cling)
