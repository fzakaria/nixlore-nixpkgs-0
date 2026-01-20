From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glide-browser: init
Date: Tue, 20 Jan 2026 11:16:21 +0000
Message-ID: <447604.c3772357677@nixpkgs.nixlore.dev>
In-Reply-To: <447604@nixpkgs.nixlore.dev>
References: <447604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447604#issuecomment-3772357677
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't build for me:

Full log: <https://gist.github.com/magnetophon/66dd0a71e03856a578649c6fb763b1cc>
Relevant excerpt:
```
firefox-glide-browser-src-patched-pnpm-deps> Done in 1m 13.3s using pnpm v10.28.0
firefox-glide-browser-src-patched-pnpm-deps> installPhase completed in 1 minutes 21 seconds
firefox-glide-browser-src-patched-pnpm-deps> Running phase: fixupPhase
copying 1 paths
copying path '/nix/store/604vmx0cl0bdz9yxvq8jvv3nlcgjps37-firefox-glide-browser-src-patched-pnpm-deps' from 'ssh://nixBuild@builder'
firefox-glide-browser-src-patched> building '/nix/store/ccxhfqznx50x9xvximz78abdkp33v4ic-firefox-glide-browser-src-patched-0.1.58a.drv' on 'ssh://nixBuild@builder'
firefox-glide-browser-src-patched> copying path '/nix/store/y4a1pyqcjhp281krkg0zf3d5bga1pbfy-nodejs-24.12.0-dev' from 'https://cache.nixos.org'...
firefox-glide-browser-src-patched> copying path '/nix/store/fa2w6jgp7a2iybcc9bcv99wfxw7wrhdp-pnpm-config-hook' from 'https://cache.nixos.org'...
copying 0 paths
firefox-glide-browser-src-patched> Running phase: unpackPhase
firefox-glide-browser-src-patched> unpacking source archive /nix/store/vcyz8imlfq4b23b51wmppvpbwqf99jx9-source
firefox-glide-browser-src-patched> source root is source
firefox-glide-browser-src-patched> setting SOURCE_DATE_EPOCH to timestamp 1768828248 of file "source/engine/sourcestamp.txt"
firefox-glide-browser-src-patched> unpackPhase completed in 1 minutes 4 seconds
firefox-glide-browser-src-patched> Running phase: patchPhase
firefox-glide-browser-src-patched> Running phase: updateAutotoolsGnuConfigScriptsPhase
firefox-glide-browser-src-patched> Updating Autotools / GNU config script to a newer upstream version: ./engine/modules/freetype2/builds/unix/config.sub
firefox-glide-browser-src-patched> Updating Autotools / GNU config script to a newer upstream version: ./engine/intl/icu/source/config.sub
firefox-glide-browser-src-patched> Updating Autotools / GNU config script to a newer upstream version: ./engine/build/autoconf/config.sub
firefox-glide-browser-src-patched> Updating Autotools / GNU config script to a newer upstream version: ./engine/nsprpub/build/autoconf/config.sub
firefox-glide-browser-src-patched> Updating Autotools / GNU config script to a newer upstream version: ./engine/modules/freetype2/builds/unix/config.guess
firefox-glide-browser-src-patched> Updating Autotools / GNU config script to a newer upstream version: ./engine/intl/icu/source/config.guess
firefox-glide-browser-src-patched> Updating Autotools / GNU config script to a newer upstream version: ./engine/build/autoconf/config.guess
firefox-glide-browser-src-patched> Updating Autotools / GNU config script to a newer upstream version: ./engine/nsprpub/build/autoconf/config.guess
firefox-glide-browser-src-patched> updateAutotoolsGnuConfigScriptsPhase completed in 32 seconds
firefox-glide-browser-src-patched> Running phase: configurePhase
firefox-glide-browser-src-patched> fixing libtool script ./engine/modules/freetype2/builds/unix/ltmain.sh
firefox-glide-browser-src-patched> ./engine/modules/freetype2/builds/unix/configure
firefox-glide-browser-src-patched> no configure script, doing nothing
firefox-glide-browser-src-patched> Executing pnpmConfigHook
firefox-glide-browser-src-patched> Error: 'pnpm' binary not found in PATH. Consider adding 'pkgs.pnpm' to 'nativeBuildInputs'.
```
