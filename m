From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.arwn-client: init at 0.2.1
Date: Wed, 08 Jul 2026 23:21:47 +0000
Message-ID: <539746.rc3547832372@nixpkgs.nixlore.dev>
In-Reply-To: <539746.patch.49586ee0f7f7@nixpkgs.nixlore.dev>
References: <539746@nixpkgs.nixlore.dev> <539746.patch.49586ee0f7f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539746#discussion_r3547832372
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arwn-client/default.nix b/pkgs/development/python-modules/arwn-client/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pythonImportsCheck = [ "arwn_client" ];
> +
> +  meta = {
> +    description = "Python client library for parsing ARWN weather station MQTT messages";
> +    homepage = "https://github.com/sdague/arwn-client";
> +    changelog = "https://github.com/sdague/arwn-client/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers.jamiemagee ];

```suggestion
    mainProgram = "arwn-client";
    maintainers = [ lib.maintainers.jamiemagee ];
```
