From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mihomo-tui: init at 0.6.0
Date: Mon, 19 Oct 2026 19:59:40 +0000
Message-ID: <547113.rc4318242288@nixpkgs.nixlore.dev>
In-Reply-To: <547113.patch.c7c44ee0eb8b@nixpkgs.nixlore.dev>
References: <547113@nixpkgs.nixlore.dev> <547113.patch.c7c44ee0eb8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547113#discussion_r4318242288
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mihomo-tui/package.nix b/pkgs/by-name/mi/mihomo-tui/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = {
> +    description = "A simple TUI dashboard for monitoring and managing Mihomo via its REST API";
> +    homepage = "https://github.com/potoo0/mihomo-tui";
> +    changelog = "https://github.com/potoo0/mihomo-tui/blob/v${finalAttrs.version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/potoo0/mihomo-tui/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
