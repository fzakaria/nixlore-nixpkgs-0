From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] searchix: init at 0.4.4
Date: Thu, 05 Mar 2026 17:10:25 +0000
Message-ID: <496233.rc2891248084@nixpkgs.nixlore.dev>
In-Reply-To: <496233.patch.f7f476c9c28c@nixpkgs.nixlore.dev>
References: <496233@nixpkgs.nixlore.dev> <496233.patch.f7f476c9c28c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496233#discussion_r2891248084
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/searchix/package.nix b/pkgs/by-name/se/searchix/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  subPackages = [ "cmd/searchix-web" ];
> +
> +  tags = [ "embed" ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

```suggestion
```
`-w` is implied by `-s`
https://tip.golang.org/doc/go1.22#linker
