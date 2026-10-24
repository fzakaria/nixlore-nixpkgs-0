From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symposium: init at 0.5.1
Date: Sat, 24 Oct 2026 13:37:39 +0000
Message-ID: <577716.rc4367287086@nixpkgs.nixlore.dev>
In-Reply-To: <577716.rc4367271377@nixpkgs.nixlore.dev>
References: <577716@nixpkgs.nixlore.dev> <577716.rc4367271377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577716#discussion_r4367287086
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/symposium/package.nix b/pkgs/by-name/sy/symposium/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [ "--version-regex=^symposium-v([0-9.]+)$" ];
> +  };
> +
> +  meta = {
> +    description = "Provides cargo-agents that matches AI coding agent skills, hooks, and MCP servers to a Rust project's dependency graph";
> +    homepage = "https://symposium.dev";
> +    changelog = "https://github.com/symposium-dev/symposium/blob/symposium-v${finalAttrs.version}/CHANGELOG.md";

You mean `src.tag`?
