From: "KuzushiCat" <KuzushiCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.jetpack-io.devbox: init at 0.1.6
Date: Thu, 02 Oct 2025 10:25:48 +0000
Message-ID: <447799.rc2398215110@nixpkgs.nixlore.dev>
In-Reply-To: <447799.rc2395992960@nixpkgs.nixlore.dev>
References: <447799@nixpkgs.nixlore.dev> <447799.rc2395992960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447799#discussion_r2398215110
X-GitHub-Login: KuzushiCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/jetpack-io.devbox/default.nix b/pkgs/applications/editors/vscode/extensions/jetpack-io.devbox/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  mktplcRef = {
> +    name = "devbox";
> +    publisher = "jetpack-io";
> +    version = "0.1.6";
> +    hash = "sha256-cPlMZzF3UNVJCz16TNPoiGknukEWXNNXnjZVMyp/Dz8=";
> +  };
> +
> +  passthru.updateScript = vscode-extension-update-script { };

Thank you for the input, I will remove the line.
