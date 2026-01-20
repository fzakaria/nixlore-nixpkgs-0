From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynix: minor cleanups
Date: Tue, 20 Jan 2026 19:14:34 +0000
Message-ID: <457085.rc2709743000@nixpkgs.nixlore.dev>
In-Reply-To: <457085.patch.94345f887bf7@nixpkgs.nixlore.dev>
References: <457085@nixpkgs.nixlore.dev> <457085.patch.94345f887bf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457085#discussion_r2709743000
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lynis/package.nix b/pkgs/by-name/ly/lynis/package.nix
> @@ -7,15 +7,15 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "CISOfy";
>      repo = "lynis";
> -    rev = version;
> -    sha256 = "sha256-f1iV9OBkycrwP3ydjaGMX45JIBtzZKHEJqnEoVuZPu4=";
> +    tag = finalAttrs.version;
> +    hash = "sha256-XMgC6KjkLgjSOBHBx7WM7C2Vm3Z/lto7CFs10kIxwZc=";

Why did you change the hash?
