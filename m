From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: init at 18.1.17
Date: Thu, 10 Sep 2026 19:11:10 +0000
Message-ID: <552262.rc3982594714@nixpkgs.nixlore.dev>
In-Reply-To: <552262.rc3797258864@nixpkgs.nixlore.dev>
References: <552262@nixpkgs.nixlore.dev> <552262.rc3797258864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552262#discussion_r3982594714
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/oh-my-pi/package.nix b/pkgs/by-name/oh/oh-my-pi/package.nix
> @@ -0,0 +1,240 @@
> [...]
> +      runHook postBuild
> +    '';
> +
> +    installPhase = ''
> +      runHook preInstall
> +
> +      mkdir -p $out
> +      find . -type d -name node_modules -exec cp -R --parents {} $out \;

Okay then!

We could always remove that later anyway

I'll rebase
