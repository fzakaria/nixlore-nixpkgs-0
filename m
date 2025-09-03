From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysterium-node: init at 1.35.4
Date: Wed, 03 Sep 2025 18:12:58 +0000
Message-ID: <439658.rc2319812808@nixpkgs.nixlore.dev>
In-Reply-To: <439658.patch.efe29d85ea31@nixpkgs.nixlore.dev>
References: <439658@nixpkgs.nixlore.dev> <439658.patch.efe29d85ea31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439658#discussion_r2319812808
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mysterium-node/package.nix b/pkgs/by-name/my/mysterium-node/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    install -Dm755 $GOPATH/bin/mysterium_node $out/bin/mysterium-node
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Mysterium Network Node -  official implementation of distributed VPN network (dVPN) protocol";

```suggestion
    description = "Official implementation of distributed VPN protocol";
```
