From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] roborev: init at 0.39.0
Date: Mon, 02 Mar 2026 18:07:32 +0000
Message-ID: <495870.rc2873923628@nixpkgs.nixlore.dev>
In-Reply-To: <495870.patch.cd0e7b9c58d6@nixpkgs.nixlore.dev>
References: <495870@nixpkgs.nixlore.dev> <495870.patch.cd0e7b9c58d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495870#discussion_r2873923628
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roborev/package.nix b/pkgs/by-name/ro/roborev/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    installShellCompletion --cmd roborev \
> +      --bash <($out/bin/roborev completion bash) \
> +      --fish <($out/bin/roborev completion fish) \
> +      --zsh <($out/bin/roborev completion zsh)
> +  '';
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = roborev;

```suggestion
    package = finalAttrs.finalPackage;
```
