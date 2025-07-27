From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egctl: init at 1.5.1
Date: Sun, 27 Jul 2025 18:49:03 +0000
Message-ID: <428636.rc2234097743@nixpkgs.nixlore.dev>
In-Reply-To: <428636.rc2233150791@nixpkgs.nixlore.dev>
References: <428636@nixpkgs.nixlore.dev> <428636.rc2233150791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428636#discussion_r2234097743
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eg/egctl/package.nix b/pkgs/by-name/eg/egctl/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    $out/bin/egctl completion fish >egctl.fish
> +    $out/bin/egctl completion zsh >egctl.zsh
> +    installShellCompletion egctl.{bash,fish,zsh}
> +  '';
> +
> +  passthru.tests = {
> +    version = testers.testVersion {
> +      package = egctl;

Thank you @acid-bong, I had tried something similar, but did not know about the `.finalPackage` attribute
