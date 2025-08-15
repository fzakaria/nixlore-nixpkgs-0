From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.continue.continue: version bump, add maintainer
Date: Fri, 15 Aug 2025 20:44:33 +0000
Message-ID: <433690.rc2279856587@nixpkgs.nixlore.dev>
In-Reply-To: <433690.patch.26ae6417113b@nixpkgs.nixlore.dev>
References: <433690@nixpkgs.nixlore.dev> <433690.patch.26ae6417113b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433690#discussion_r2279856587
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/continue.continue/default.nix b/pkgs/applications/editors/vscode/extensions/continue.continue/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    downloadPage = "https://marketplace.visualstudio.com/items?itemName=Continue.continue";
> +    homepage = "https://github.com/continuedev/continue";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [
> +      raroh73
> +      flacks
> +    ];
> +    platforms = [

Consider using 'lib.platforms.unix' instead
