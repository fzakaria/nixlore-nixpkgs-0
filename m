From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers: add kacper-uminski, pyml: 20231101 -> 20250807, infer: init at 1.3.0, codechecker: 6.24.0 -> 6.28.0
Date: Sun, 12 Jul 2026 18:55:23 +0000
Message-ID: <535237.rc3566913966@nixpkgs.nixlore.dev>
In-Reply-To: <535237.patch.7234c843ad93@nixpkgs.nixlore.dev>
References: <535237@nixpkgs.nixlore.dev> <535237.patch.7234c843ad93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535237#discussion_r3566913966
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/infer/package.nix b/pkgs/by-name/in/infer/package.nix
> @@ -0,0 +1,247 @@
> [...]
> +  # Options
> +  withErlang ? true,
> +  withJava ? true,
> +  withLLVM ? true,
> +  withRust ? false,
> +}:
> +let
> +  pname = "infer";

matches https://repology.org/project/infer/versions :+1:
