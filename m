From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feishu-cli: init at 1.7.0
Date: Sun, 08 Mar 2026 03:25:23 +0000
Message-ID: <496453.rc2901220523@nixpkgs.nixlore.dev>
In-Reply-To: <496453.patch.8c3c75c8888b@nixpkgs.nixlore.dev>
References: <496453@nixpkgs.nixlore.dev> <496453.patch.8c3c75c8888b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496453#discussion_r2901220523
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feishu-cli/package.nix b/pkgs/by-name/fe/feishu-cli/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  subPackages = [ "." ];
> +
> +  ldflags = [ "-X main.Version=${finalAttrs.src.tag}" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "CLI for Feishu";

```suggestion
    description = "CLI for Feishu Open Platform";
```
