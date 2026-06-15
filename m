From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-act-runner: init at 0.13.0
Date: Mon, 15 Jun 2026 22:29:37 +0000
Message-ID: <530693.rc3416940552@nixpkgs.nixlore.dev>
In-Reply-To: <530693.patch.486069670130@nixpkgs.nixlore.dev>
References: <530693@nixpkgs.nixlore.dev> <530693.patch.486069670130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530693#discussion_r3416940552
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-act-runner/package.nix b/pkgs/by-name/gi/github-act-runner/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Reverse-engineered self-hosted GitHub Actions runner (Go)";
> +    homepage = "https://github.com/ChristopherHX/github-act-runner";
> +    changelog = "https://github.com/ChristopherHX/github-act-runner/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/ChristopherHX/github-act-runner/releases/tag/${finalAttrs.src.tag}";
```
