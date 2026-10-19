From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grimoire-deadlock: init at 1.35.1
Date: Mon, 19 Oct 2026 21:09:08 +0000
Message-ID: <519608.rc4318894774@nixpkgs.nixlore.dev>
In-Reply-To: <519608.patch.66776d3bcaa3@nixpkgs.nixlore.dev>
References: <519608@nixpkgs.nixlore.dev> <519608.patch.66776d3bcaa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519608#discussion_r4318894774
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grimoire-deadlock/package.nix b/pkgs/by-name/gr/grimoire-deadlock/package.nix
> @@ -0,0 +1,199 @@
> [...]
> +    fi
> +  '';
> +
> +  # resources/vpkmerge is gitignored (normally fetched by the postinstall
> +  # script), but electron-builder.yml lists it as extraResources. Provide the
> +  # nix-built binary under the exact name the app resolves. Runtime primarily
> +  # uses VPKMERGE_BINARY from the wrapper; this keeps the packaged layout
> +  # complete and self-consistent.

```suggestion
```
