From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgit: init at 1.1.3
Date: Wed, 13 May 2026 15:41:53 +0000
Message-ID: <518355.rc3235566177@nixpkgs.nixlore.dev>
In-Reply-To: <518355.rc3226836496@nixpkgs.nixlore.dev>
References: <518355@nixpkgs.nixlore.dev> <518355.rc3226836496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518355#discussion_r3235566177
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkgit/package.nix b/pkgs/by-name/pk/pkgit/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  git,
> +  makeWrapper,
> +  nix-update-script,
> +  versionCheckHook,
> +}:
> +
> +buildNimPackage (finalAttrs: {
> +  __structuredAttrs = true;

Ah sorry for the noise.. I didn't know this was being enforced on new packages and that `nim_builder` was incompatible...I'll look into updating `nim_builder`.
