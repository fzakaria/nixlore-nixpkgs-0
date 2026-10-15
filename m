From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] context-mode: 1.0.143 -> 1.0.169, install the opencode plugin entry
Date: Thu, 15 Oct 2026 21:02:31 +0000
Message-ID: <567569.rc4288246633@nixpkgs.nixlore.dev>
In-Reply-To: <567569.patch.e6453a99006e@nixpkgs.nixlore.dev>
References: <567569@nixpkgs.nixlore.dev> <567569.patch.e6453a99006e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567569#discussion_r4288246633
X-GitHub-Login: SuperSandro2000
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

```suggestion
    # re-export the bundled build of build/server.js
```
