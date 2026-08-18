From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.mirage-bootvar: init at 1.0.1
Date: Tue, 18 Aug 2026 12:51:08 +0000
Message-ID: <553889.rc3804187002@nixpkgs.nixlore.dev>
In-Reply-To: <553889.patch.8a4404e49b81@nixpkgs.nixlore.dev>
References: <553889@nixpkgs.nixlore.dev> <553889.patch.8a4404e49b81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553889#discussion_r3804187002
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-logs/default.nix b/pkgs/development/ocaml-modules/mirage-logs/default.nix
> @@ -5,41 +5,39 @@
> [...]
> -    lwt
> -    alcotest
> -  ];
> +  checkInputs = [ alcotest ];
>  
>    meta = {
> -    description = "Reporter for the Logs library that writes log messages to stderr, using a Mirage `CLOCK` to add timestamps";
> +    description = "A Mirage reporter for the Logs library";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

> * `meta.description` must:
>  ...
>  * Not start with the definite or an indefinite article.

```suggestion
    description = "Mirage reporter for the Logs library";
```
