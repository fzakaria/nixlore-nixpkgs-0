From: "seirl" <seirl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] subsai: init at 1.6.2-unstable-2026-04-20
Date: Sat, 14 Nov 2026 23:02:42 +0000
Message-ID: <586862.rc4576055558@nixpkgs.nixlore.dev>
In-Reply-To: <586862.rc4546678078@nixpkgs.nixlore.dev>
References: <586862@nixpkgs.nixlore.dev> <586862.rc4546678078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586862#discussion_r4576055558
X-GitHub-Login: seirl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subsai/package.nix b/pkgs/by-name/su/subsai/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +  python3Packages,
> +  fetchFromGitHub,
> +  ffmpeg,
> +}:
> +
> +python3Packages.buildPythonApplication {
> +  pname = "subsai";
> +  version = "1.6.2-unstable-2026-04-20";

Done!
