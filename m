From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages: update on 2025-11-21
Date: Sat, 22 Nov 2025 11:05:56 +0000
Message-ID: <463867.c3566547071@nixpkgs.nixlore.dev>
In-Reply-To: <463867@nixpkgs.nixlore.dev>
References: <463867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463867#issuecomment-3566547071
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `telescope-nvim` regression:
> 
> ```
> structuredAttrs is enabled
> Running phase: unpackPhase
> @nix { "action": "setPhase", "phase": "unpackPhase" }
> unpacking source archive /nix/store/qx4b9zc5w5r7fj3bbkgxbnvaiakq3skn-source
> source root is source
> Running phase: patchPhase
> @nix { "action": "setPhase", "phase": "patchPhase" }
> Running phase: updateAutotoolsGnuConfigScriptsPhase
> @nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
> Running phase: configurePhase
> @nix { "action": "setPhase", "phase": "configurePhase" }
> substituteStream() in derivation lua5.1-telescope.nvim-scm-1: ERROR: pattern \'autoload\'\, doesn't match anything in file '/build/telescope.nvim-scm-1.rockspec'
> ```

The scm rockspec has been updated on luarocks.org, so the override can be removed.
