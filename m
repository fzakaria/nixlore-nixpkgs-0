From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-sweep: init at 0.8.0
Date: Thu, 18 Dec 2025 14:02:13 +0000
Message-ID: <472014.rc2631222244@nixpkgs.nixlore.dev>
In-Reply-To: <472014.patch.6b906cc026c0@nixpkgs.nixlore.dev>
References: <472014@nixpkgs.nixlore.dev> <472014.patch.6b906cc026c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472014#discussion_r2631222244
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-sweep/package.nix b/pkgs/by-name/ni/nix-sweep/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    $out/bin/nix-sweep man ./manpages
> +    installManPage ./manpages/*
> +
> +    echo "Generating shell completions"
> +    mkdir ./completions
> +    $out/bin/nix-sweep completions ./completions
> +    installShellCompletion completions/nix-sweep.{bash,fish,zsh}
> +  '';

I don't know how to feel about the `echo`s, I personally woud keep them out, but I think in the end it doesn't really matter, so it's up to you :)
