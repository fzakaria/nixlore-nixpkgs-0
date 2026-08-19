From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rosec: init at 0.0.28
Date: Wed, 19 Aug 2026 16:36:20 +0000
Message-ID: <519494.rc3814904037@nixpkgs.nixlore.dev>
In-Reply-To: <519494.patch.08392c4798a3@nixpkgs.nixlore.dev>
References: <519494@nixpkgs.nixlore.dev> <519494.patch.08392c4798a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519494#discussion_r3814904037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rosec-gnome-keyring/package.nix b/pkgs/by-name/ro/rosec-gnome-keyring/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  nativeBuildInputs = [ lld ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "A GNOME keyring provider for rosec";

```suggestion
    description = "GNOME keyring provider for rosec";
```
