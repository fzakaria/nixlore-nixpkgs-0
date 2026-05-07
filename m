From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sjmcl: init at 1.0.0
Date: Thu, 07 May 2026 06:53:30 +0000
Message-ID: <517564.rc3199449238@nixpkgs.nixlore.dev>
In-Reply-To: <517564.patch.07f2e7cc4afc@nixpkgs.nixlore.dev>
References: <517564@nixpkgs.nixlore.dev> <517564.patch.07f2e7cc4afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517564#discussion_r3199449238
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sj/sjmcl/package.nix b/pkgs/by-name/sj/sjmcl/package.nix
> @@ -0,0 +1,116 @@
> +{
> +  addDriverRunpath,
> +  alsa-lib,
> +  desktop-file-utils,
> +  flite,
> +  gamemode,

`gamemode` is listed as an input but is not referenced anywhere in this derivation. Please either wire it into the wrapper (e.g. add `gamemode.lib` to the runtime library set conditionally) or remove it from the argument list to avoid unused inputs.
