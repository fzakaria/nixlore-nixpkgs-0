From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harmonoid: init at 0.3.10
Date: Tue, 23 Sep 2025 05:57:20 +0000
Message-ID: <445392.rc2371239489@nixpkgs.nixlore.dev>
In-Reply-To: <445392.patch.108ef9653fff@nixpkgs.nixlore.dev>
References: <445392@nixpkgs.nixlore.dev> <445392.patch.108ef9653fff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445392#discussion_r2371239489
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/harmonoid/package.nix b/pkgs/by-name/ha/harmonoid/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    cp -r . $out/Applications/Harmonoid.app
> +  ''
> +  + ''
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Plays & manages your music library. Looks beautiful & juicy.";

```suggestion
    description = "Plays & manages your music library";
```
