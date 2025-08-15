From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.continue.continue: version bump, add maintainer
Date: Fri, 15 Aug 2025 20:27:20 +0000
Message-ID: <433690.rc2279828998@nixpkgs.nixlore.dev>
In-Reply-To: <433690.patch.26ae6417113b@nixpkgs.nixlore.dev>
References: <433690@nixpkgs.nixlore.dev> <433690.patch.26ae6417113b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433690#discussion_r2279828998
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/continue.continue/default.nix b/pkgs/applications/editors/vscode/extensions/continue.continue/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +      publisher = "Continue";
> +      version = "1.1.76";
> +    }
> +    // sources.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
> +  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
> +  buildInputs = [ (lib.getLib stdenv.cc.cc) ];
> +  meta = {
> +    changelog = "https://marketplace.visualstudio.com/items/Continue.continue";

The changelog URL points to the marketplace page instead of an actual changelog. Consider using a more specific changelog URL like 'https://github.com/continuedev/continue/releases' or remove this field if no proper changelog is available.
```suggestion
    changelog = "https://github.com/continuedev/continue/releases";
```
