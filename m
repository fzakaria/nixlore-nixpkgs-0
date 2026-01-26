From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: init at unstable-2025-01-21
Date: Mon, 26 Jan 2026 20:23:22 +0000
Message-ID: <483141.rc2729123312@nixpkgs.nixlore.dev>
In-Reply-To: <483141.rc2722497604@nixpkgs.nixlore.dev>
References: <483141@nixpkgs.nixlore.dev> <483141.rc2722497604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483141#discussion_r2729123312
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xl/xla/package.nix b/pkgs/by-name/xl/xla/package.nix
> @@ -0,0 +1,183 @@
> [...]
> +    hash = "sha256-ZhgMIVs3Z4dTrkRWDqaPC/i7yJz2dsYXrZbjzqvPX3E=";
> +  };
> +
> +  bazel = bazel_7; # from .bazelversion
> +
> +  nativeBuildInputs = [
> +    git
> +    pythonEnv

oops, yeah i accidentally removed this while cleaning up the diff for submitting. should be fixed in c778c6f19108
