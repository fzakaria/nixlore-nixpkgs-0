From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waytator: init at 1.2.4
Date: Sat, 18 Jul 2026 23:47:29 +0000
Message-ID: <540465.rc3609433127@nixpkgs.nixlore.dev>
In-Reply-To: <540465.patch.b760c10522d6@nixpkgs.nixlore.dev>
References: <540465@nixpkgs.nixlore.dev> <540465.patch.b760c10522d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540465#discussion_r3609433127
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waytator/package.nix b/pkgs/by-name/wa/waytator/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    pkg-config
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    gtk4
> +    libadwaita
> +    tesseract

```suggestion
```
You don't need this as a `builtInput` since it's called directly in `postFixup`.
