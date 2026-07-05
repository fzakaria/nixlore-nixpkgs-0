From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seanime: 3.8.7 -> 3.9.0
Date: Sun, 05 Jul 2026 16:55:07 +0000
Message-ID: <538686.c4886812002@nixpkgs.nixlore.dev>
In-Reply-To: <538686@nixpkgs.nixlore.dev>
References: <538686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538686#issuecomment-4886812002
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


hum I thought nixpkgs-review would have shared the logs but maybe I needed to enable a flag. Here it is anyway
 
```
┃        > Running phase: unpackPhase
┃        > unpacking source archive /nix/store/5xgm83s53hx5v6z3fkh9fdhr8mhgviwk-source/seanime-web
┃        > source root is seanime-web
┃        > Running phase: patchPhase
┃        > Running phase: updateAutotoolsGnuConfigScriptsPhase
┃        > Running phase: configurePhase
┃        > no configure script, doing nothing
┃        > Running phase: buildPhase
┃        > Error: couldn't fetch node_modules/@esbuild/linux-s390x at https://registry.npmjs.org/@esbuild/linux-s390x/-/linux-s390x-0.27.7.tgz: the server made an unrecoverable HTTP protocol violation
┃        >
┃        > Caused by:
┃        >     [92] Stream error in the HTTP/2 framing layer
┃        For full logs, run:
┃          nix log /nix/store/7fzd12fkn04iad0nckad49jbbkkn5hi0-npm-deps.drv
```
