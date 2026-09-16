From: "utopiatopia" <utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Proton-Drive-CLI
Date: Wed, 16 Sep 2026 07:31:18 +0000
Message-ID: <550980.rc4023542378@nixpkgs.nixlore.dev>
In-Reply-To: <550980.patch.c81441aada8a@nixpkgs.nixlore.dev>
References: <550980@nixpkgs.nixlore.dev> <550980.patch.c81441aada8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550980#discussion_r4023542378
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    '';
> +  };
> +in
> +buildFHSEnv {
> +  name = "proton-drive-cli";
> +
> +  targetPkgs =
> +    p: with p; [

Minor styling thing, perhaps use `pkgs` instead of `p`? It makes it slightly more readable for new maintainers, and follows the same style as the [Nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#sec-fhs-environments) for `buildFHSEnv`
