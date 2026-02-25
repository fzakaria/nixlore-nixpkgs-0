From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leet-helix: init at 0.2.3-unstable-2026-02-24
Date: Wed, 25 Feb 2026 02:07:20 +0000
Message-ID: <492301.rc2850434092@nixpkgs.nixlore.dev>
In-Reply-To: <492301.patch.52e826e1b4b0@nixpkgs.nixlore.dev>
References: <492301@nixpkgs.nixlore.dev> <492301.patch.52e826e1b4b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492301#discussion_r2850434092
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leet-helix/package.nix b/pkgs/by-name/le/leet-helix/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  doCheck = true;
> +
> +  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
> +
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=HEAD" ]; };
> +
> +  meta = {
> +    description = "A game to practice your Helix editor skills with code challenges";

[Meta attributes](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)

```suggestion
    description = "Game to practice your Helix editor skills with code challenges";
```
