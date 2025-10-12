From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-oneapi.{base,hpc}: init at 2025.2.1.44
Date: Sun, 12 Oct 2025 13:23:59 +0000
Message-ID: <448561.rc2424025286@nixpkgs.nixlore.dev>
In-Reply-To: <448561.rc2423303919@nixpkgs.nixlore.dev>
References: <448561@nixpkgs.nixlore.dev> <448561.rc2423303919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448561#discussion_r2424025286
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/intel-oneapi/default.nix b/pkgs/development/libraries/intel-oneapi/default.nix
> @@ -0,0 +1,179 @@
> [...]
> +          # Used to check if there's enough disk space
> +          bc
> +          bubblewrap
> +
> +          autoPatchelfHook
> +
> +          # For patchShebangs
> +          python3

Hm, good point!
