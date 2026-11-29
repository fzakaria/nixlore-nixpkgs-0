From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u2c: init at 2.25
Date: Sun, 29 Nov 2026 19:58:01 +0000
Message-ID: <595085.rc4732928712@nixpkgs.nixlore.dev>
In-Reply-To: <595085.patch.ec2c4f43ca6e@nixpkgs.nixlore.dev>
References: <595085@nixpkgs.nixlore.dev> <595085.patch.ec2c4f43ca6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595085#discussion_r4732928712
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u2/u2c/package.nix b/pkgs/by-name/u2/u2c/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +      ${builtins.readFile ./update.sh}
> +
> +      update-source-version \
> +        "$UPDATE_NIX_ATTR_PATH" \
> +        "$version" \
> +        --rev="$rev" \
> +        --print-changes
> +    '';

Why assemble the source like this? You can just add that final command to `update.sh`, right?
