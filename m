From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 21:29:38 +0000
Message-ID: <553364.rc4591850719@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4585776220@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4585776220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4591850719
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +          type = "object";
> +          properties = {
> +            enable = {
> +              default = false;
> +              description = "Enable boot";
> +              readOnly = false;
> +              type = "boolean";
> +              x-declarations = [ ];

It is required to comply with the OpenAPI spec and JSON Schema strict metaschema validation rules

How much we care about them is to be discussed, but fwiw I made it a boolean parameter enabled by default to prevents strict schema validators and linters from rejecting the schema
