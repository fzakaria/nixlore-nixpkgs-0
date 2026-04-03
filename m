From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] euro-office-documentserver: init at 9.3.7-1
Date: Fri, 03 Apr 2026 05:08:38 +0000
Message-ID: <504934.rc3031462625@nixpkgs.nixlore.dev>
In-Reply-To: <504934.patch.10b7e08b1530@nixpkgs.nixlore.dev>
References: <504934@nixpkgs.nixlore.dev> <504934.patch.10b7e08b1530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504934#discussion_r3031462625
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/euro-office-documentserver/package.nix b/pkgs/by-name/eu/euro-office-documentserver/package.nix
> @@ -0,0 +1,237 @@
> [...]
> +    meta = {
> +      description = "Euro-Office Document Server is an online office suite comprising viewers and editors";
> +      longDescription = ''
> +        Euro-Office Document Server is an online office suite comprising viewers and editors for texts, spreadsheets and presentations,
> +        fully compatible with Office Open XML formats: .docx, .xlsx, .pptx and enabling collaborative editing in real time.
> +      '';
> +      homepage = "https://github.com/Euro-Office/DocumentServer";
> +      license = lib.licenses.agpl3Plus;

```suggestion
      license = lib.licenses.agpl3Only;
```
