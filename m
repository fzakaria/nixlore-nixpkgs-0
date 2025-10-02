From: "KuzushiCat" <KuzushiCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.jetpack-io.devbox: init at 0.1.6
Date: Thu, 02 Oct 2025 10:27:14 +0000
Message-ID: <447799.rc2398219903@nixpkgs.nixlore.dev>
In-Reply-To: <447799.rc2395993587@nixpkgs.nixlore.dev>
References: <447799@nixpkgs.nixlore.dev> <447799.rc2395993587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447799#discussion_r2398219903
X-GitHub-Login: KuzushiCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/jetpack-io.devbox/default.nix b/pkgs/applications/editors/vscode/extensions/jetpack-io.devbox/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    version = "0.1.6";
> +    hash = "sha256-cPlMZzF3UNVJCz16TNPoiGknukEWXNNXnjZVMyp/Dz8=";
> +  };
> +
> +  passthru.updateScript = vscode-extension-update-script { };
> +
> +  meta = {
> +    description = "This is the official VSCode extension for devbox open source project by jetify.com";

I will change this.
