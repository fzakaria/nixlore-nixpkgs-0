From: "eana" <eana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] context-mode: 1.0.143 -> 1.0.169, install the opencode plugin entry
Date: Fri, 16 Oct 2026 14:27:43 +0000
Message-ID: <567569.rc4295722542@nixpkgs.nixlore.dev>
In-Reply-To: <567569.rc4288237877@nixpkgs.nixlore.dev>
References: <567569@nixpkgs.nixlore.dev> <567569.rc4288237877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567569#discussion_r4295722542
X-GitHub-Login: eana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/context-mode/package.nix b/pkgs/by-name/co/context-mode/package.nix
> @@ -3,50 +3,104 @@
> [...]
> +
> +    export default async (input) => plugin.server(input);
> +    EOF
> +
> +    # zod is the plugin's one remaining bare import (zod3tov4.js). Bun
> +    # resolves it by walking up from the importing file, so a node_modules
> +    # dir beside build/ suffices; unpacked rather than symlinked since
> +    # fetchurl yields a tarball, not a loadable module directory.

Done
