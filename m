From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixedit: init at 0.1.0
Date: Fri, 20 Mar 2026 21:32:23 +0000
Message-ID: <501736.rc2968072451@nixpkgs.nixlore.dev>
In-Reply-To: <501736.patch.fc561f5ef8dc@nixpkgs.nixlore.dev>
References: <501736@nixpkgs.nixlore.dev> <501736.patch.fc561f5ef8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501736#discussion_r2968072451
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixedit/package.nix b/pkgs/by-name/ni/nixedit/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp nixedit $out/bin/
> +  '';
> +
> +  meta = with lib; {
> +    description = "A TUI for editing NixOS configuration files";

```suggestion
    description = "TUI for editing NixOS configuration files";
```
As per the contribution guidelines, `description` should not start with articles (a, an, the)
