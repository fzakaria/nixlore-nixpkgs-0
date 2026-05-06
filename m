From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tooi: init at 0.24.0; textual-fspicker: init at 1.0.0
Date: Wed, 06 May 2026 22:25:36 +0000
Message-ID: <514866.rc3197891060@nixpkgs.nixlore.dev>
In-Reply-To: <514866.patch.d3bb3312e346@nixpkgs.nixlore.dev>
References: <514866@nixpkgs.nixlore.dev> <514866.patch.d3bb3312e346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514866#discussion_r3197891060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-fspicker/default.nix b/pkgs/development/python-modules/textual-fspicker/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  dependencies = [
> +    textual
> +  ];
> +
> +  pythonImportsCheck = [ "textual_fspicker" ];
> +
> +  meta = {
> +    description = "A Textual widget library for picking things in the filesystem";

```suggestion
    description = "Textual widget library for picking things in the filesystem";
```
