From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openclaw: 2026.6.5 -> 2026.6.6
Date: Tue, 16 Jun 2026 21:54:39 +0000
Message-ID: <532096.rc3424264867@nixpkgs.nixlore.dev>
In-Reply-To: <532096.patch.eef73d6f32bb@nixpkgs.nixlore.dev>
References: <532096@nixpkgs.nixlore.dev> <532096.patch.eef73d6f32bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532096#discussion_r3424264867
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
> @@ -5,16 +5,20 @@
>    fetchFromGitHub,
>    fetchPnpmDeps,
>    pnpmConfigHook,
> -  pnpm_11,
> +  pnpm_10,

Wait, we can't switch back to pnpm 10, they upgraded to pnpm 11 already.
