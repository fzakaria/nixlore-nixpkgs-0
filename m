From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openlogi: init at 0.4.1
Date: Wed, 03 Jun 2026 16:43:13 +0000
Message-ID: <527640.rc3350321030@nixpkgs.nixlore.dev>
In-Reply-To: <527640.patch.f20b63984c2e@nixpkgs.nixlore.dev>
References: <527640@nixpkgs.nixlore.dev> <527640.patch.f20b63984c2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527640#discussion_r3350321030
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openlogi/package.nix b/pkgs/by-name/op/openlogi/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Local-first alternative to Logitech Options+ for HID++ devices";
> +    homepage = "https://openlogi.org/";
> +    changelog = "https://github.com/AprilNEA/OpenLogi/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/AprilNEA/OpenLogi/releases/tag/${finalAttrs.src.tag}";
```
nitpick
Or alternatively you could use your CHANGELOG file https://github.com/AprilNEA/OpenLogi/blob/master/CHANGELOG.md
I don't know what's better
