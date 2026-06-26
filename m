From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rift: init at 0.4.3
Date: Fri, 26 Jun 2026 04:14:25 +0000
Message-ID: <535471.rc3479094719@nixpkgs.nixlore.dev>
In-Reply-To: <535471.r4576635011@nixpkgs.nixlore.dev>
References: <535471@nixpkgs.nixlore.dev> <535471.r4576635011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535471#discussion_r3479094719
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rift/package.nix b/pkgs/by-name/ri/rift/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    touch $out
> +  '';
> +
> +  meta = {
> +    description = "Rust Tiling window manager for macOS";
> +    homepage = "https://github.com/acsandmann/rift";
> +    changelog = "https://github.com/acsandmann/rift/releases/tag/v${finalAttrs.version}";
> +    mainProgram = "rift";

Consider adding `meta.maintainers` for this new package so there is a clear ownership/contact point for future updates (typically the submitter or upstream maintainer). This usually requires also adding yourself to `lib.maintainers` if not already present.
