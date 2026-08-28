From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tooi: init at 0.27.0; textual-fspicker: init at 1.0.0
Date: Fri, 28 Aug 2026 13:53:44 +0000
Message-ID: <557307.rc3881133844@nixpkgs.nixlore.dev>
In-Reply-To: <557307.patch.75849b104709@nixpkgs.nixlore.dev>
References: <557307@nixpkgs.nixlore.dev> <557307.patch.75849b104709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557307#discussion_r3881133844
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tooi/package.nix b/pkgs/by-name/to/tooi/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  pythonImportsCheck = [ "tooi" ];
> +
> +  meta = {
> +    description = "Text-based user interface for Mastodon, Pleroma and friends";
> +    mainProgram = "tooi";
> +    homepage = "https://codeberg.org/ihabunek/tooi";
> +    changelog = "https://codeberg.org/ihabunek/tooi/src/tag/${finalAttrs.version}/CHANGELOG.md";

```suggestion
    changelog = "https://codeberg.org/ihabunek/tooi/src/tag/${finalAttrs.src.tag}/CHANGELOG.md";
```
