From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Fri, 27 Mar 2026 12:13:36 +0000
Message-ID: <503858.rc3000653350@nixpkgs.nixlore.dev>
In-Reply-To: <503858.patch.14dc5d0eda7a@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.patch.14dc5d0eda7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3000653350
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -352,7 +352,136 @@ let
> [...]
> +      outputs a file created from the generator at the file path with all instances of
> +
> +      { _secret = "/path/to/secret" }
> +
> +      in the attrset replaced with the contents of the file
> +      "/path/to/secret" in the output file.
> +
> +      The second argument exposes the following options:

there seems to be a standard format to describe function parameters in docstrings, see e.g. `lib/lists.nix`
