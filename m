From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] txm: init at 0.1.4
Date: Mon, 13 Jul 2026 00:17:45 +0000
Message-ID: <541015.rc3567432340@nixpkgs.nixlore.dev>
In-Reply-To: <541015.patch.66cafe6c0f4a@nixpkgs.nixlore.dev>
References: <541015@nixpkgs.nixlore.dev> <541015.patch.66cafe6c0f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541015#discussion_r3567432340
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tx/txm/package.nix b/pkgs/by-name/tx/txm/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  cargoHash = "sha256-ZGoIIPuDZUata7YmKOMCYcwc8Dlxo0s8W6eogK8qWsE=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Terminal math rendering engine with LaTeX support";
> +    homepage = "https://github.com/thatmagicalcat/txm";
> +    changelog = "https://github.com/thatmagicalcat/txm/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/thatmagicalcat/txm/releases/tag/${finalAttrs.src.tag}";
```
