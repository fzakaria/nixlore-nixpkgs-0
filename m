From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-arch-lint: init at 1.13.0
Date: Mon, 22 Sep 2025 15:47:31 +0000
Message-ID: <445236.rc2369105919@nixpkgs.nixlore.dev>
In-Reply-To: <445236.patch.37676209d136@nixpkgs.nixlore.dev>
References: <445236@nixpkgs.nixlore.dev> <445236.patch.37676209d136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445236#discussion_r2369105919
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-arch-lint/package.nix b/pkgs/by-name/go/go-arch-lint/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +      installShellCompletion --cmd go-arch-lint \
> +        --bash <(${goarchlintBin}/bin/go-arch-lint completion bash) \
> +        --fish <(${goarchlintBin}/bin/go-arch-lint completion fish) \
> +        --zsh <(${goarchlintBin}/bin/go-arch-lint completion zsh)
> +    '';
> +
> +  meta = {
> +    description = "GoLang architecture linter (checker) tool. Will check all project import path and compare with arch rules defined in yml file.";

```suggestion
    description = "GoLang architecture linter (checker) tool. Will check all project import path and compare with arch rules defined in yml file";
```
