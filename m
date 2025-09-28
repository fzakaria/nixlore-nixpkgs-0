From: "scottmckendry" <scottmckendry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cl-parse: init at 0.7.0
Date: Sun, 28 Sep 2025 20:11:43 +0000
Message-ID: <446984.rc2386316222@nixpkgs.nixlore.dev>
In-Reply-To: <446984.rc2386313996@nixpkgs.nixlore.dev>
References: <446984@nixpkgs.nixlore.dev> <446984.rc2386313996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446984#discussion_r2386316222
X-GitHub-Login: scottmckendry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cl-parse/package.nix b/pkgs/by-name/cl/cl-parse/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    installShellCompletion --cmd cl-parse \
> +      --bash <($out/bin/cl-parse completion bash) \
> +      --zsh <($out/bin/cl-parse completion zsh) \
> +      --fish <($out/bin/cl-parse completion fish)
> +  '';

Thank you. I've applied the update.
