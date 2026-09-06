From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] font-awesome: use installFonts
Date: Sun, 06 Sep 2026 18:07:48 +0000
Message-ID: <560619.c5561136939@nixpkgs.nixlore.dev>
In-Reply-To: <560619@nixpkgs.nixlore.dev>
References: <560619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560619#issuecomment-5561136939
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
   font-awesome> Running phase: installPhase
  font-awesome> ERROR: installFonts: Consider adding "webfont" to outputs to install woff/woff2 files.
  font-awesome> ERROR: installFonts: Alternatively, set dontInstallWebfonts to silence this.
  error: Cannot build '/nix/store/yazmwkc582ramaniz2n3kgws2lj3inhg-font-awesome-7.2.0.drv'.
         Reason: builder failed with exit code 1.
         Output paths:
           /nix/store/cj9h7idl2rl5x0p7y88b92d1cry9l077-font-awesome-7.2.0
         Last 12 log lines:
         > Running phase: unpackPhase
         > unpacking source archive /nix/store/mzdvb5f0bqa070j7vy8wzb28c2i8x53l-source
         > source root is source
         > Running phase: patchPhase
         > Running phase: updateAutotoolsGnuConfigScriptsPhase
         > Running phase: configurePhase
         > no configure script, doing nothing
         > Running phase: buildPhase
         > no Makefile or custom buildPhase, doing nothing
         > Running phase: installPhase
         > ERROR: installFonts: Consider adding "webfont" to outputs to install woff/woff2 files.
         > ERROR: installFonts: Alternatively, set dontInstallWebfonts to silence this.
         For full logs, run:
           nix log /nix/store/yazmwkc582ramaniz2n3kgws2lj3inhg-font-awesome-7.2.0.drv
  error: Cannot build '/nix/store/363j23j8a8ydhyz8fhpnwwbixswl2hzw-review-shell.drv'.
         Reason: 4 dependencies failed.
         Output paths:
           /nix/store/y80q0x3zik5xgcgqy26g06ik7jdf4dqn-review-shell
  4 packages failed to build:
  font-awesome font-awesome_4 font-awesome_5 font-awesome_6

```
