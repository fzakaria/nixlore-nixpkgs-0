From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.viztracer: init at 1.1.1
Date: Sun, 28 Jun 2026 23:43:26 +0000
Message-ID: <536140.rc3488725047@nixpkgs.nixlore.dev>
In-Reply-To: <536140.patch.4a5269510ee4@nixpkgs.nixlore.dev>
References: <536140@nixpkgs.nixlore.dev> <536140.patch.4a5269510ee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536140#discussion_r3488725047
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/viztracer/default.nix b/pkgs/development/python-modules/viztracer/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    export HOME="$PWD/.home"
> +    mkdir -p "$HOME"
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A debugging and profiling tool that can trace and visualize python code execution";

```suggestion
    description = "Debugging and profiling tool that can trace and visualize python code execution";
```
also sorry just saw this we don't allow descriptions to start with articles
