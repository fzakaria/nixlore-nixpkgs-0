From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seiri: init at 0.4.3
Date: Wed, 06 Aug 2025 02:31:35 +0000
Message-ID: <431095.rc2255719056@nixpkgs.nixlore.dev>
In-Reply-To: <431095.patch.cfcb0b4149a7@nixpkgs.nixlore.dev>
References: <431095@nixpkgs.nixlore.dev> <431095.patch.cfcb0b4149a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431095#discussion_r2255719056
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seiri/package.nix b/pkgs/by-name/se/seiri/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  cargoHash = "sha256-qsyrYxdGtjiJmV1KuCLq8MpdZ+KxMIzLe4HKxNxcXK8=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Language-agnostic project visualization tool";
> +    homepage = "https://github.com/tarolling/seiri";
> +    changelog = "https://github.com/tarolling/seiri/releases/tag/${finalAttrs.src.tag}";

https://github.com/NixOS/nixpkgs/issues/367739
```suggestion
    changelog = "https://github.com/tarolling/seiri/releases/tag/v${finalAttrs.version}";
```
