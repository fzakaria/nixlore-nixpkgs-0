From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tone3000: init at 0.0.12
Date: Mon, 19 Oct 2026 22:11:26 +0000
Message-ID: <571548.rc4319395115@nixpkgs.nixlore.dev>
In-Reply-To: <571548@nixpkgs.nixlore.dev>
References: <571548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571548#discussion_r4319395115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tone3000-bin/package.nix b/pkgs/by-name/to/tone3000-bin/package.nix
> @@ -0,0 +1,242 @@
> [...]
> +        hash = "sha256-wfCUYVIgdjheQGDKqb9YOvtqbKlhVay1tSco2KImb6c=";
> +      };
> +    };
> +    updateScript = nix-update-script {
> +      # fetchurl subpackages do not point back to this file via meta.position.
> +      extraArgs = [
> +        "--override-filename"
> +        "pkgs/by-name/to/tone3000-bin/package.nix"

```suggestion
        "pkgs/by-name/to/tone3000/package.nix"
```
