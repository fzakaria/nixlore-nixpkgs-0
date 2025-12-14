From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: 0.5.2 -> 0.6.0
Date: Sun, 14 Dec 2025 14:56:33 +0000
Message-ID: <470093.rc2617210762@nixpkgs.nixlore.dev>
In-Reply-To: <470093.patch.b8bc22382c9a@nixpkgs.nixlore.dev>
References: <470093@nixpkgs.nixlore.dev> <470093.patch.b8bc22382c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470093#discussion_r2617210762
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcamera/package.nix b/pkgs/by-name/li/libcamera/package.nix
> @@ -112,6 +112,7 @@ stdenv.mkDerivation rec {
>      "-Dv4l2=true"
>      (lib.mesonEnable "tracing" withTracing)
>      (lib.mesonEnable "qcam" withQcam)
> +    "-Dlibunwind=disabled"

Is there a reason we do not want this? If so - that should be in a comment.
