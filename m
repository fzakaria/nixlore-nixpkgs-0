From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bbedit: init at 15.5.3
Date: Tue, 23 Sep 2025 06:11:43 +0000
Message-ID: <445197.rc2371260488@nixpkgs.nixlore.dev>
In-Reply-To: <445197.patch.035d05ea35a6@nixpkgs.nixlore.dev>
References: <445197@nixpkgs.nixlore.dev> <445197.patch.035d05ea35a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445197#discussion_r2371260488
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bb/bbedit/package.nix b/pkgs/by-name/bb/bbedit/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    mkdir -p "$out/Applications"
> +    cp -r *.app "$out/Applications"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A powerful and full-featured professional HTML and text editor for macOS";

```suggestion
    description = "Powerful and full-featured professional HTML and text editor for macOS";
```
