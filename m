From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bsol-grub2-theme: init at 1.0
Date: Fri, 09 Jan 2026 04:22:39 +0000
Message-ID: <474472.rc2674767426@nixpkgs.nixlore.dev>
In-Reply-To: <474472.patch.bcb384982a95@nixpkgs.nixlore.dev>
References: <474472@nixpkgs.nixlore.dev> <474472.patch.bcb384982a95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474472#discussion_r2674767426
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bs/bsol-grub2-theme/package.nix b/pkgs/by-name/bs/bsol-grub2-theme/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    cp -r bsol/ $out/
> +  '';
> +
> +  # Allow auto-update using `nixpkgs-update` ran by the update bot
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Blue Screen of Death-like theme for Grub";

```suggestion
    description = "Blue Screen of Death-like theme for GRUB";
```
