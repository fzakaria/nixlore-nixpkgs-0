From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Mon, 20 Apr 2026 18:00:09 +0000
Message-ID: <503858.rc3112669137@nixpkgs.nixlore.dev>
In-Reply-To: <503858.patch.14dc5d0eda7a@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.patch.14dc5d0eda7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3112669137
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -232,127 +232,206 @@ let
> [...]
> +        - `generator`: `a -> String` the function generating the config file.
> +          It takes one argument, an arbitrary value of nested lists and attrsets
> +          and produces a string which is the config file itself in the expected format (json, yaml, etc.).
> +        - `escape_style`: a string which currently can only be `json` which describes
> +          how the decrypted secret should be sanitized to be embedded into the config file.
> +          For example, this tells to escape the quote `"` character by adding a backslash when
> +          replacing a placeholder in a JSON string with a secret containing a quote.
> +          Secrets that are marked as should not be quoted `quote = false` will not be escaped.

maybe clarify marked as what
