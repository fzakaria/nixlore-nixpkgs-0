From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimega: init at 3.0.1
Date: Mon, 27 Jul 2026 04:10:34 +0000
Message-ID: <544060.rc3654340058@nixpkgs.nixlore.dev>
In-Reply-To: <544060.patch.cdaea70f2bcf@nixpkgs.nixlore.dev>
References: <544060@nixpkgs.nixlore.dev> <544060.patch.cdaea70f2bcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544060#discussion_r3654340058
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minimega/package.nix b/pkgs/by-name/mi/minimega/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    # Wrap minidoc to pass the base and root paths
> +    wrapProgram $out/bin/minidoc \
> +      --add-flags "-base $out/share/doc/template" \
> +      --add-flags "-root $out/share/doc/content"
> +  '';
> +
> +  meta = {
> +    description = "Minimega is a tool for launching and managing virtual machines";

```suggestion
    description = "Tool for launching and managing virtual machines";
```
