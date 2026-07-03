From: "mcbarton" <mcbarton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus-cpp: init at 0.10.0
Date: Fri, 03 Jul 2026 15:43:07 +0000
Message-ID: <537184.rc3520841741@nixpkgs.nixlore.dev>
In-Reply-To: <537184.patch.f245dd649174@nixpkgs.nixlore.dev>
References: <537184@nixpkgs.nixlore.dev> <537184.patch.f245dd649174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537184#discussion_r3520841741
X-GitHub-Login: mcbarton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cpp/xeus-cpp.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cpp/xeus-cpp.nix
> @@ -0,0 +1,182 @@
> [...]
> +  cling,
> +  llvmPackages_21,
> +  gcc-unwrapped,
> +
> +  # Jupyter / xeus stack
> +  xeus,
> +  xeus-zmq,
> +  nlohmann_json,

xeus-cpp is only compatible with nlohmann_json version 3.12.0. nlohmann_json had some breaking changes between version 3.11.3  and 3.12.0. I can't remember exactly what they were though.
