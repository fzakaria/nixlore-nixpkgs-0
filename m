From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-pr-review: init at 1.6.2
Date: Tue, 07 Jul 2026 15:04:34 +0000
Message-ID: <539160.rc3537527123@nixpkgs.nixlore.dev>
In-Reply-To: <539160.rc3537213407@nixpkgs.nixlore.dev>
References: <539160@nixpkgs.nixlore.dev> <539160.rc3537213407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539160#discussion_r3537527123
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-pr-review/package.nix b/pkgs/by-name/gh/gh-pr-review/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    installShellCompletion --cmd gh-pr-review \
> +      --zsh <($out/bin/gh-pr-review completion zsh) \
> +      --fish <($out/bin/gh-pr-review completion fish) \
> +      --bash <($out/bin/gh-pr-review completion bash)
> +  '';
> +
> +  meta = {
> +    description = "GitHub CLI extension that adds full inline PR review comment support — view, navigate, reply to, and resolve review threads directly from the terminal. LLM-ready and ideal for automated PR review agents";

> Description is far too long imo

I agree - it was what `nix-init` parsed from the GitHub repo...
