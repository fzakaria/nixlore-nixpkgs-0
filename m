From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] guileImportsCheckHook: init and convert various
Date: Mon, 14 Sep 2026 01:05:08 +0000
Message-ID: <562657.rc4001538761@nixpkgs.nixlore.dev>
In-Reply-To: <562657.rc3997974801@nixpkgs.nixlore.dev>
References: <562657@nixpkgs.nixlore.dev> <562657.rc3997974801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562657#discussion_r4001538761
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/guileImportsCheckHook.section.md b/doc/hooks/guileImportsCheckHook.section.md
> @@ -0,0 +1,25 @@
> [...]
> +  guileImportsCheckHook,
> +  # ...
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  # ...
> +
> +  nativeBuildInputs = [ guileImportsCheckHook ];

nvm skill issue.
