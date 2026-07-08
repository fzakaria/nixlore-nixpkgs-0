From: "brsvh" <brsvh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyline: init at 1.11.0
Date: Wed, 08 Jul 2026 07:28:35 +0000
Message-ID: <538842.rc3542045069@nixpkgs.nixlore.dev>
In-Reply-To: <538842.patch.34734785b751@nixpkgs.nixlore.dev>
References: <538842@nixpkgs.nixlore.dev> <538842.patch.34734785b751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538842#discussion_r3542045069
X-GitHub-Login: brsvh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flyline/package.nix b/pkgs/by-name/fl/flyline/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  doCheck = false;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A Bash plugin to replace readline for a modern line editing experience: syntax highlighting, agent integration, rich prompts, tooltips, fuzzy history search, and more!";

`description` is a bit too long.

https://github.com/NixOS/nixpkgs/blob/45f76c8a8eab35de5b48df8c5eaa5b7485815df1/pkgs/README.md#L488-L496

Detailed feature descriptions should be moved to `meta.longDescription`.
