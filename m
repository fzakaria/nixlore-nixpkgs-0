From: "pelikanade" <pelikanade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orbstack: init at 1.11.3-19358
Date: Fri, 08 Aug 2025 05:03:48 +0000
Message-ID: <427676.c3166587096@nixpkgs.nixlore.dev>
In-Reply-To: <427676@nixpkgs.nixlore.dev>
References: <427676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427676#issuecomment-3166587096
X-GitHub-Login: pelikanade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
>
> Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)
>
> Command: `nixpkgs-review pr 427676`
>
> Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/16822286821
>
>
> ---
> ### `x86_64-darwin` (sandbox = true)
>
>   :x: 1 package failed to build:
>
>
- orbstack
>
>
>
> ---
>
> Error logs: `x86_64-darwin`
>
> orbstack
> <pre>
> Folders: 100
> Files: 177
> Alternate Streams: 4
> Alternate Streams Size: 210
> Size:       775776990
> Compressed: 484863091
> source root is .
> setting SOURCE_DATE_EPOCH to timestamp 1749311205 of file "./.DS_Store"
> Running phase: patchPhase
> @nix { "action": "setPhase", "phase": "patchPhase" }
> Running phase: configurePhase
> @nix { "action": "setPhase", "phase": "configurePhase" }
> no configure script, doing nothing
> Running phase: buildPhase
> @nix { "action": "setPhase", "phase": "buildPhase" }
> no Makefile or custom buildPhase, doing nothing
> Running phase: installPhase
> @nix { "action": "setPhase", "phase": "installPhase" }
> ln: failed to create symbolic link '/nix/store/dlgf0wv381cdrcbm9y103n5nh7badzap-orbstack-1.11.3/bin/orb': No such file or directory</pre>
>
>
>
>
> ---
> ### `aarch64-darwin` (sandbox = true)
>
>   :x: 1 package failed to build:
>
>
- orbstack
>
>
>
> ---
>
> Error logs: `aarch64-darwin`
>
> orbstack
> <pre>Files: 179
> Alternate Streams: 4
> Alternate Streams Size: 210
> Size:       769684370
> Compressed: 451954873
> source root is .
> setting SOURCE_DATE_EPOCH to timestamp 1749311212 of file "./.DS_Store"
> Running phase: patchPhase
> @nix { "action": "setPhase", "phase": "patchPhase" }
> Running phase: updateAutotoolsGnuConfigScriptsPhase
> @nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
> Running phase: configurePhase
> @nix { "action": "setPhase", "phase": "configurePhase" }
> no configure script, doing nothing
> Running phase: buildPhase
> @nix { "action": "setPhase", "phase": "buildPhase" }
> no Makefile or custom buildPhase, doing nothing
> Running phase: installPhase
> @nix { "action": "setPhase", "phase": "installPhase" }
> ln: failed to create symbolic link '/nix/store/m2wg919p3dp7zfw08k9ng44d1nmgf61s-orbstack-1.11.3/bin/orb': No such file or directory</pre>
>
>
>
>

This is weird.

Will try to rebuild and see what I can do
