From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Fri, 27 Mar 2026 12:12:06 +0000
Message-ID: <503858.rc3000647341@nixpkgs.nixlore.dev>
In-Reply-To: <503858.patch.14dc5d0eda7a@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.patch.14dc5d0eda7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3000647341
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -352,7 +352,136 @@ let
> [...]
> -    genJqSecretsReplacement =
> +    genJqSecretsReplacement = genSecretsReplacement toJSON;
> +
> +    /*
> +      Takes a generator, some options, an attrset and a file path and generates a bash snippet that
> +      outputs a file created from the generator at the file path with all instances of
> +
> +      { _secret = "/path/to/secret" }

given the docstring would render as markdown, it would make sense to use code blocks around the code snippets
