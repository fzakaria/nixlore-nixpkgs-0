From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-pandoc: init at 0.10.5
Date: Sat, 04 Oct 2025 23:43:32 +0000
Message-ID: <448587.rc2404209100@nixpkgs.nixlore.dev>
In-Reply-To: <448587.patch.44c73a56cfc9@nixpkgs.nixlore.dev>
References: <448587@nixpkgs.nixlore.dev> <448587.patch.44c73a56cfc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448587#discussion_r2404209100
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-pandoc/package.nix b/pkgs/by-name/md/mdbook-pandoc/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +      changelog = "https://github.com/max-heller/mdbook-pandoc/releases/tag/${self.src.rev}";
> +      license = with lib.licenses; [
> +        asl20
> +        # or
> +        mit
> +      ];
> +      maintainers = with lib.maintainers; [
> +        AndersonTorres

```suggestion
```
