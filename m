From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: init at unstable-2025-01-21
Date: Fri, 23 Jan 2026 19:13:01 +0000
Message-ID: <483141.rc2722497604@nixpkgs.nixlore.dev>
In-Reply-To: <483141.patch.20c34f99dfbd@nixpkgs.nixlore.dev>
References: <483141@nixpkgs.nixlore.dev> <483141.patch.20c34f99dfbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483141#discussion_r2722497604
X-GitHub-Login: Sigmanificient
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

This does not seems to be declared at the moment?
