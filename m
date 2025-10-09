From: "heisfer" <heisfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mender-cli: init at 1.12.0
Date: Thu, 09 Oct 2025 21:26:05 +0000
Message-ID: <449975.rc2417996842@nixpkgs.nixlore.dev>
In-Reply-To: <449975.patch.844e63b1a7fd@nixpkgs.nixlore.dev>
References: <449975@nixpkgs.nixlore.dev> <449975.patch.844e63b1a7fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449975#discussion_r2417996842
X-GitHub-Login: heisfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mender-cli/package.nix b/pkgs/by-name/me/mender-cli/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    installShellCompletion --cmd mender-cli \
> +      --bash <($out/bin/mender-cli completion bash) \
> +      --fish <($out/bin/mender-cli completion fish) \
> +      --zsh <($out/bin/mender-cli completion zsh) \
> +  '';
> +
> +  meta = {
> +    description = "A general-purpose CLI for the Mender backend";

```suggestion
    description = "General-purpose CLI for the Mender backend";
```
