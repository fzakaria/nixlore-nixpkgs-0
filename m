From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citron-emu: init at version 0.12.25
Date: Wed, 04 Feb 2026 17:15:21 +0000
Message-ID: <482846.rc2765091147@nixpkgs.nixlore.dev>
In-Reply-To: <482846.patch.0422085da960@nixpkgs.nixlore.dev>
References: <482846@nixpkgs.nixlore.dev> <482846.patch.0422085da960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482846#discussion_r2765091147
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/citron-emu/package.nix b/pkgs/by-name/ci/citron-emu/package.nix
> @@ -0,0 +1,207 @@
> [...]
> +
> +  passthru = {
> +    withOptimsation = callPackage ./package.nix (args // { withOptimisation = true; });
> +  };
> +
> +  meta = {
> +    homepage = "https://citron-emu.org";
> +    changelog = "https://git.citron-emu.org/Citron/Emulator/releases/tag/0.12.25";

```suggestion
    changelog = "https://git.citron-emu.org/Citron/Emulator/releases/tag/${finalAttrs.version}";
```
