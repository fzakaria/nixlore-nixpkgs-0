From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier, yosys, openroad: use external abc-verifier
Date: Mon, 09 Feb 2026 10:03:26 +0000
Message-ID: <487363.rc2781720257@nixpkgs.nixlore.dev>
In-Reply-To: <487363.rc2781643676@nixpkgs.nixlore.dev>
References: <487363@nixpkgs.nixlore.dev> <487363.rc2781643676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487363#discussion_r2781720257
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
> @@ -27,7 +28,7 @@
>    yosys-ghdl,
>    yosys-symbiflow,
>    nix-update-script,
> -  enablePython ? true, # enable python binding
> +  enablePython ? true,

Indeed. It's fine to remove it, you're right.
