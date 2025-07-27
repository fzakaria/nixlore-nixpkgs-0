From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.discord-webhook: init at 1.4.1
Date: Sun, 27 Jul 2025 02:37:38 +0000
Message-ID: <428383.rc2233601057@nixpkgs.nixlore.dev>
In-Reply-To: <428383.patch.0833dfa4cab4@nixpkgs.nixlore.dev>
References: <428383@nixpkgs.nixlore.dev> <428383.patch.0833dfa4cab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428383#discussion_r2233601057
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/discord-webhook/default.nix b/pkgs/development/python-modules/discord-webhook/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "execute discord webhooks";

```suggestion
    description = "Execute discord webhooks";
```
