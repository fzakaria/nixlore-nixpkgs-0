From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode: 0.2.33 -> 0.3.22
Date: Sun, 20 Jul 2025 18:50:29 +0000
Message-ID: <426047.c3094703546@nixpkgs.nixlore.dev>
In-Reply-To: <426047@nixpkgs.nixlore.dev>
References: <426047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426047#issuecomment-3094703546
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already update to this version, and isn't working now:

```bash
┏━ 1 Errors:
┃ error: builder for '/nix/store/sy8qr0drhpb6fvx8da9b5zn7f99j4c67-opencode-node_modules-0.3.22.drv' failed with…
┃        last 11 log lines:
┃        > Running phase: unpackPhase
┃        > unpacking source archive /nix/store/c6m866ydisalrvmns5358q15ddcg7m89-source
┃        > source root is source
┃        > Running phase: patchPhase
┃        > Running phase: updateAutotoolsGnuConfigScriptsPhase
┃        > Running phase: buildPhase
┃        > bun install v1.2.18 (0d4089ea)
┃        > Resolving dependencies
┃        > Resolved, downloaded and extracted [108]
┃        > error: lockfile had changes, but lockfile is frozen
┃        > note: try re-running without --frozen-lockfile and commit the updated lockfile
┃        For full logs, run 'nix log /nix/store/sy8qr0drhpb6fvx8da9b5zn7f99j4c67-opencode-node_modules-0.3.22.d…
```
