From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: add extraNixpkgsConfig argument
Date: Fri, 31 Oct 2025 23:10:33 +0000
Message-ID: <457204.rc2482916442@nixpkgs.nixlore.dev>
In-Reply-To: <457204.patch.0d5f9e66414c@nixpkgs.nixlore.dev>
References: <457204@nixpkgs.nixlore.dev> <457204.patch.0d5f9e66414c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457204#discussion_r2482916442
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -26,6 +26,8 @@
>    quickTest ? false,
>    # Don't try to eval packages marked as broken.
>    includeBroken ? false,
> +  # Customize the config used to evaluate nixpkgs
> +  extraNixpkgsConfig ? { },

For later: Once you start using this in nixos-cuda, please add a *code* comment here at the argument pointing to the location of use, so that we don't lose track of this.
