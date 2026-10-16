From: "eana" <eana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] context-mode: 1.0.143 -> 1.0.169, install the opencode plugin entry
Date: Fri, 16 Oct 2026 14:27:22 +0000
Message-ID: <567569.rc4295719131@nixpkgs.nixlore.dev>
In-Reply-To: <567569.rc4288246633@nixpkgs.nixlore.dev>
References: <567569@nixpkgs.nixlore.dev> <567569.rc4288246633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567569#discussion_r4295719131
X-GitHub-Login: eana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/context-mode/package.nix b/pkgs/by-name/co/context-mode/package.nix
> @@ -3,50 +3,104 @@
> [...]
> -      insight \
>        scripts \
>        skills \
>        $out/lib/context-mode/
>  
> +    # server.bundle.mjs is the bundled build of build/server.js (sdk/ajv
> +    # inlined, only node: builtins imported) - re-export it instead of
> +    # resolving the sdk tree.

Done
