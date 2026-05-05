From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 9router: init at 0.5.75
Date: Tue, 05 May 2026 20:11:12 +0000
Message-ID: <516830.c4382646034@nixpkgs.nixlore.dev>
In-Reply-To: <516830@nixpkgs.nixlore.dev>
References: <516830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516830#issuecomment-4382646034
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to build on x86_64-linux I got the following error message:
```
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/x96454flqbljm5pa5avi8cdpa9x3aggr-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       >
       > ERROR: No lock file!
       >
       > package-lock.json or npm-shrinkwrap.json is required to make sure
       > that npmDepsHash doesn't change when packages are updated on npm.
       >
       > Hint: You can copy a vendored package-lock.json file via postPatch.
```
