From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ketch: init at 0.9.3
Date: Sat, 20 Jun 2026 23:49:36 +0000
Message-ID: <533656.rc3447668405@nixpkgs.nixlore.dev>
In-Reply-To: <533656.patch.d2db8c7399fb@nixpkgs.nixlore.dev>
References: <533656@nixpkgs.nixlore.dev> <533656.patch.d2db8c7399fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533656#discussion_r3447668405
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/ketch/package.nix b/pkgs/by-name/ke/ketch/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  versionCheckProgramArg = "version";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Fast, stateless CLI for web search and scrape. Built for AI agents.";
> +    homepage = "https://chain.sh/ketch/";
> +    changelog = "https://github.com/1broseidon/ketch/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/1broseidon/ketch/releases/tag/v${finalAttrs.version}";
```
