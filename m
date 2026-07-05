From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus-cpp: init at 0.10.0
Date: Sun, 05 Jul 2026 10:13:10 +0000
Message-ID: <537184.rc3524677820@nixpkgs.nixlore.dev>
In-Reply-To: <537184.rc3520841741@nixpkgs.nixlore.dev>
References: <537184@nixpkgs.nixlore.dev> <537184.rc3520841741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537184#discussion_r3524677820
X-GitHub-Login: thomasjm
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

Okay, we're on the right version then.
