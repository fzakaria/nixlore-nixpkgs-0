From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] macdown-se: init at 1.0.0
Date: Sun, 20 Sep 2026 18:15:46 +0000
Message-ID: <565297.rc4057679513@nixpkgs.nixlore.dev>
In-Reply-To: <565297.patch.4f30767e82e4@nixpkgs.nixlore.dev>
References: <565297@nixpkgs.nixlore.dev> <565297.patch.4f30767e82e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565297#discussion_r4057679513
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macdown-se/package.nix b/pkgs/by-name/ma/macdown-se/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      MacDown SE is the native Apple Silicon continuation of the classic
> +      native Markdown editor for macOS, featuring built-in Model Context
> +      Protocol (MCP) server integration and AppKit performance.
> +    '';
> +    homepage = "https://github.com/eldris-io/macdown-se";
> +    license = lib.licenses.mit;
> +    platforms = [ "aarch64-darwin" ];
> +    maintainers = [ ];

Thanks for the contribution! Would you be open to adding yourself as a maintainer for this package? Having an active maintainer is great practice, and it helps prevent the package from breaking and wasting Hydra resources down the line.
