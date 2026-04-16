From: "asimpson" <asimpson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcx: init at 0.2.7
Date: Thu, 16 Apr 2026 20:27:42 +0000
Message-ID: <510670.rc3096177056@nixpkgs.nixlore.dev>
In-Reply-To: <510670.rc3095940267@nixpkgs.nixlore.dev>
References: <510670@nixpkgs.nixlore.dev> <510670.rc3095940267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510670#discussion_r3096177056
X-GitHub-Login: asimpson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcx/package.nix b/pkgs/by-name/gc/gcx/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +      --fish <($out/bin/gcx completion fish) \
> +      --zsh <($out/bin/gcx completion zsh)
> +  '';
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +    command = "gcx --version";
> +  };

oh good to know, thank you!
