From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.google-auth-oauthllib: 1.3.1 -> 1.4.0
Date: Mon, 25 May 2026 20:45:42 +0000
Message-ID: <524177.c4537128582@nixpkgs.nixlore.dev>
In-Reply-To: <524177@nixpkgs.nixlore.dev>
References: <524177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524177#issuecomment-4537128582
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 524177`
Commit: `85911606fae3b74dc554f6730837459c7bd1afbe`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- pgadmin4-desktopmode

  :white_check_mark: 45 packages built:

- beancount_2 (python313Packages.beancount_2)
- browsr
- calibre-web
- dvc-with-remotes
- gam
- gcalcli
- git-annex-remote-googledrive
- gyb
- lieer
- parsedmarc
- pgadmin4
- python313Packages.bash-kernel
- python313Packages.bugwarrior
- python313Packages.drivelib
- python313Packages.dvc-gs
- python313Packages.gcsa
- python313Packages.gcsfs
- python313Packages.google-auth-oauthlib
- python313Packages.google-nest-sdm
- python313Packages.gspread
- python313Packages.oauthenticator
- python313Packages.otter-grader
- python313Packages.papermill
- python313Packages.pins
- python313Packages.pyannote-audio
- python313Packages.pydata-google-auth
- whisperx (python313Packages.whisperx)
- python314Packages.bash-kernel
- python314Packages.beancount_2
- python314Packages.bugwarrior
- python314Packages.drivelib
- python314Packages.dvc-gs
- python314Packages.gcsa
- python314Packages.gcsfs
- python314Packages.google-auth-oauthlib
- python314Packages.google-nest-sdm
- python314Packages.gspread
- python314Packages.oauthenticator
- python314Packages.otter-grader
- python314Packages.papermill
- python314Packages.pyannote-audio
- python314Packages.pydata-google-auth
- python314Packages.whisperx
- whisper-ctranslate2
- xeus-cling

---

pgadmin4-desktopmode
<pre>➤ YN0000: │ /nix/var/nix/b/6fmnngk899psfg930hx63j9z50/xfs-c320d579 STDOUT ➤ YN0000: CHANGELOG.md
➤ YN0000: │ /nix/var/nix/b/6fmnngk899psfg930hx63j9z50/xfs-c320d579 STDOUT ➤ YN0000: LICENSE
➤ YN0000: │ /nix/var/nix/b/6fmnngk899psfg930hx63j9z50/xfs-c320d579 STDOUT ➤ YN0000: README.md
➤ YN0000: │ /nix/var/nix/b/6fmnngk899psfg930hx63j9z50/xfs-c320d579 STDOUT ➤ YN0000: lib/bundle.js
➤ YN0000: │ /nix/var/nix/b/6fmnngk899psfg930hx63j9z50/xfs-c320d579 STDOUT ➤ YN0000: lib/bundle.js.map
➤ YN0000: │ /nix/var/nix/b/6fmnngk899psfg930hx63j9z50/xfs-c320d579 STDOUT ➤ YN0000: lib/index.d.ts
➤ YN0000: │ /nix/var/nix/b/6fmnngk899psfg930hx63j9z50/xfs-c320d579 STDOUT ➤ YN0000: lib/index.js
➤ YN0000: │ /nix/var/nix/b/6fmnngk899psfg930hx63j9z50/xfs-c320d579 STDOUT ➤ YN0000: lib/index.js.map
➤ YN0000: │ /nix/var/nix/b/6fmnngk899psfg930hx63j9z50/xfs-c320d579 STDOUT ➤ YN0000: lib/styles.css
➤ YN0000: │ /nix/var/nix/b/6fmnngk899psfg930hx63j9z50/xfs-c320d579 STDOUT ➤ YN0000: lib/styles.css.map
➤ YN0000: │ /nix/var/nix/b/6fmnngk899psfg930hx63j9z50/xfs-c320d579 STDOUT ➤ YN0000: package.json
➤ YN0000: │ /nix/var/nix/b/6fmnngk899psfg930hx63j9z50/xfs-c320d579 STDOUT ➤ YN0000: Package archive generated in /nix/var/nix/b/6fmnngk899psfg930hx63j9z50/xfs-c320d579/package.tgz
➤ YN0000: │ /nix/var/nix/b/6fmnngk899psfg930hx63j9z50/xfs-c320d579 STDOUT ➤ YN0000: Done in 0s 44ms
(node:94878) Warning: File descriptor 20 closed but not opened in unmanaged mode
(Use `node --trace-warnings ...` to show where the warning was created)
➤ YN0000: └ Completed in 1s 765ms
➤ YN0000: ┌ Link step
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0001---exceptionYN00018;;: │ Error: While persisting /nix/var/nix/b/6fmnngk899psfg930hx63j9z50/source/web/.yarn/cache/es-set-tostringtag-npm-2.1.0-4e55705d3f-ef2ca9ce49.zip/node_modules/es-set-tostringtag/ -&gt; /nix/var/nix/b/6fmnngk899psfg930hx63j9z50/source/web/node_modules/es-set-tostringtag EBADF: bad file descriptor, write
➤ YN0000: └ Completed in 4s 926ms
➤ YN0000: · Failed with errors in 6s 807ms</pre>
