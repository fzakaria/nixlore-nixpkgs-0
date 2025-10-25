From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccusage: init at 18.0.11
Date: Sat, 25 Oct 2025 08:44:50 +0000
Message-ID: <453892.rc2462669864@nixpkgs.nixlore.dev>
In-Reply-To: <453892.patch.8ea8d55e476e@nixpkgs.nixlore.dev>
References: <453892@nixpkgs.nixlore.dev> <453892.patch.8ea8d55e476e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453892#discussion_r2462669864
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/ccusage/package.nix b/pkgs/by-name/cc/ccusage/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A CLI tool for analyzing Claude Code usage from local JSONL files";

```suggestion
    description = "CLI tool for analyzing Claude Code usage from local JSONL files";
```
