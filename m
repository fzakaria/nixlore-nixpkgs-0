From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocqPackages.hierarchy-builder: 1.10.2 -> 1.10.3
Date: Thu, 25 Jun 2026 08:00:33 +0000
Message-ID: <534996.rc3472789575@nixpkgs.nixlore.dev>
In-Reply-To: <534996.patch.45906568b22e@nixpkgs.nixlore.dev>
References: <534996@nixpkgs.nixlore.dev> <534996.patch.45906568b22e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534996#discussion_r3472789575
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/hierarchy-builder/default.nix b/pkgs/development/rocq-modules/hierarchy-builder/default.nix
> @@ -17,10 +17,12 @@ let
> [...]
>        with lib.versions;
>        lib.switch rocq-core.rocq-version [
> +        (case (range "9.0" "9.2") "1.10.3")
>          (case (range "9.0" "9.1") "1.10.2")
>          (case (range "9.0" "9.1") "1.10.0")
>          (case (range "9.0" "9.1") "1.9.1")
>        ] null;
> +    release."1.10.3".sha256 = "sha256-y13KxzLulIu39Ci3aMc1cZG4tw3LL2ab7U9snI6jrXc=";

```suggestion
    release."1.10.3".hash = "sha256-y13KxzLulIu39Ci3aMc1cZG4tw3LL2ab7U9snI6jrXc=";
```
