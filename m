From: "LambdaBytes" <LambdaBytes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sping: init at 1.6.0
Date: Sat, 17 Oct 2026 01:44:46 +0000
Message-ID: <569222.rc4300779331@nixpkgs.nixlore.dev>
In-Reply-To: <569222.rc4300518369@nixpkgs.nixlore.dev>
References: <569222@nixpkgs.nixlore.dev> <569222.rc4300518369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569222#discussion_r4300779331
X-GitHub-Login: LambdaBytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sping/package.nix b/pkgs/by-name/sp/sping/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    installShellCompletion --zsh target/assets/completions/_sping
> +    installShellCompletion --fish target/assets/completions/sping.fish
> +  '';
> +
> +  meta = {
> +    description = "Terminal-native real-time connectivity monitor with network context diagnostics";
> +    homepage = "https://github.com/LambdaBytes/sping";
> +    changelog = "https://github.com/LambdaBytes/sping/releases/tag/v${finalAttrs.version}";

Applied, folded into the sping: init at 1.6.0 commit. Thanks!
