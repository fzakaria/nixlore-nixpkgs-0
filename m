From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitpulsar: init at 1.3.1
Date: Thu, 27 Aug 2026 13:48:25 +0000
Message-ID: <554013.rc3872320090@nixpkgs.nixlore.dev>
In-Reply-To: <554013.patch.26a12e9c5251@nixpkgs.nixlore.dev>
References: <554013@nixpkgs.nixlore.dev> <554013.patch.26a12e9c5251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554013#discussion_r3872320090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitpulsar/package.nix b/pkgs/by-name/gi/gitpulsar/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +      --prefix PATH : "${lib.makeBinPath [ git ]}"
> +    )
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A fast, native Git client for GNOME";

```suggestion
    description = "Fast, native Git client for GNOME";
```
see contributing guide
