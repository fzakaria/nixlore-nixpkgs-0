From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea-cli: init at 2.0.0
Date: Fri, 20 Nov 2026 20:29:27 +0000
Message-ID: <586962.rc4647333027@nixpkgs.nixlore.dev>
In-Reply-To: <586962.patch.87ac0e7e4d98@nixpkgs.nixlore.dev>
References: <586962@nixpkgs.nixlore.dev> <586962.patch.87ac0e7e4d98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586962#discussion_r4647333027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitea-cli/package.nix b/pkgs/by-name/gi/gitea-cli/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    installShellCompletion --cmd gt \
> +      --bash <($out/bin/gt completion bash) \
> +      --fish <($out/bin/gt completion fish) \
> +      --powershell <($out/bin/gt completion powershell) \
> +      --zsh <($out/bin/gt completion zsh)
> +
> +    mkdir -p $out/share/man/man1
> +    $out/bin/gt man --output-file $out/share/man/man1/gt.1

Please use installManPage
