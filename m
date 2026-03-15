From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alcarin-tengwar: init at 0.83
Date: Sun, 15 Mar 2026 23:28:51 +0000
Message-ID: <500240.rc2937528418@nixpkgs.nixlore.dev>
In-Reply-To: <500240.patch.7082a72f59ba@nixpkgs.nixlore.dev>
References: <500240@nixpkgs.nixlore.dev> <500240.patch.7082a72f59ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500240#discussion_r2937528418
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alcarin-tengwar/package.nix b/pkgs/by-name/al/alcarin-tengwar/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +        ''
> +    }
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Alcarin Tengwar is a Tengwar (script invented by J. R. R. Tolkien) typeface. It is designed with an academic context in mind.";

Description should be short (one sentence) and not include the package name
```suggestion
    description = "Typeface designed to provide Tengwar symbols";
```
