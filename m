From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus-cpp: init at 0.10.0
Date: Fri, 03 Jul 2026 16:50:02 +0000
Message-ID: <537184.rc3521089403@nixpkgs.nixlore.dev>
In-Reply-To: <537184.rc3520841741@nixpkgs.nixlore.dev>
References: <537184@nixpkgs.nixlore.dev> <537184.rc3520841741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537184#discussion_r3521089403
X-GitHub-Login: pbsds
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

should be 3.12.0 on unstable https://github.com/NixOS/nixpkgs/blob/b5aa0fbd538984f6e3d201be0005b4463d8b09f8/pkgs/by-name/nl/nlohmann_json/package.nix#L18
