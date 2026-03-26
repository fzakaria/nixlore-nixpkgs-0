From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirpstack-gateway-mesh: init at 4.1.3
Date: Thu, 26 Mar 2026 08:16:55 +0000
Message-ID: <501582.rc2993181667@nixpkgs.nixlore.dev>
In-Reply-To: <501582.patch.0a8686a247b3@nixpkgs.nixlore.dev>
References: <501582@nixpkgs.nixlore.dev> <501582.patch.0a8686a247b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501582#discussion_r2993181667
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chirpstack-gateway-mesh/package.nix b/pkgs/by-name/ch/chirpstack-gateway-mesh/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Turn LoRa gateways into a relays for extending the range of LoRa networks";

```suggestion
    changelog = "https://github.com/chirpstack/chirpstack-gateway-mesh/releases/tag/v${version}"
    description = "Turn LoRa gateways into a relays for extending the range of LoRa networks";
```
