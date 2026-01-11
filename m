From: "AndrielFR" <AndrielFR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: php-codesniffer
Date: Sun, 11 Jan 2026 03:23:41 +0000
Message-ID: <475334.c3733927648@nixpkgs.nixlore.dev>
In-Reply-To: <475334@nixpkgs.nixlore.dev>
References: <475334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475334#issuecomment-3733927648
X-GitHub-Login: AndrielFR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's happening here too.

```nix
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/dsvxx3q7ja0sg67vjf2lglrp1hpmpid3-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: composerInstallConfigureHook
Setting COMPOSER_ROOT_VERSION to 4.0.0
Finished phase: composerInstallConfigureHook
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: composerInstallBuildHook
Setting some required environment variables for Composer...
Restoring Composer vendor directory to 'vendor'...
Generating optimized autoloader and restoring 'bin' directory...
No composer.lock file present. Updating dependencies to latest instead of installing from lock file. See https://getcomposer.org/install for more information.
Loading composer repositories with package information
Cannot create cache directory /homeless-shelter/.cache/composer/repo/https---repo.packagist.org/, or directory is not writable. Proceeding without cache. See also cache-read-only config if your filesystem is read-only.

In HttpDownloader.php line 329:

  Network disabled, request canceled: https://repo.packagist.org/packages.jso
  n


install [--prefer-source] [--prefer-dist] [--prefer-install PREFER-INSTALL] [--dry-run] [--download-only] [--dev] [--no-suggest] [--no-dev] [--no-autoloader] [--no-progress] [--no-install] [--audit] [--audit-format AUDIT-FORMAT] [-v|vv|vvv|--verbose] [-o|--optimize-aut>
```
