From: "alinarielle" <alinarielle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgs.releaseTools.debBuild`: Debian and Ubuntu images do not build
Date: Wed, 20 May 2026 10:43:05 +0000
Message-ID: <433008.c4497528348@nixpkgs.nixlore.dev>
In-Reply-To: <433008@nixpkgs.nixlore.dev>
References: <433008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433008#issuecomment-4497528348
X-GitHub-Login: alinarielle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have the same issue with
```
nix-repl> :b pkgs.releaseTools.debBuild { diskImage = pkgs.vmTools.makeImageFromDebDist pkgs.vmTools.debDistros.debian13x86_6
4; diskImageFormat = "qcow2"; buildInputs = []; meta.description = "desc"; src = ./.; name = "acme.deb"; }
error: builder for '/nix/store/x53wzrnx84pxh3gf39b9i1cw698mc4n7-debian-build-debian-13.2-trixie-amd64.drv' failed with exit code 127;
       last 2 log lines:
       > structuredAttrs is enabled
       > /nix/store/4f6rq6a383g3q2gk7ryd24qs44kqqrmk-functions.sh: line 15: mkdir: command not found
       For full logs, run:
             nix log /nix/store/x53wzrnx84pxh3gf39b9i1cw698mc4n7-debian-build-debian-13.2-trixie-amd64.drv
```
