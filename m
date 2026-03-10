From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octavePackages.statistics: 1.8.0 -> 1.8.2
Date: Tue, 10 Mar 2026 15:00:14 +0000
Message-ID: <498438.c4032092236@nixpkgs.nixlore.dev>
In-Reply-To: <498438@nixpkgs.nixlore.dev>
References: <498438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498438#issuecomment-4032092236
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
(ins)[nix-shell:~/.cache/nixpkgs-review/pr-498438]$ nix shell --impure --expr 'with import ./nixpkgs {}; octave.withPackages (p: with p;[ statistics ])' --command octave --eval "pkg list"
Package Name  | Version | Installation directory
--------------+---------+-----------------------
   datatypes  |   1.2.0 | .../share/octave/octave_packages/datatypes-1.2.0
          io  |   2.7.1 | .../share/octave/octave_packages/io-2.7.1
  statistics  |   1.8.2 | .../share/octave/octave_packages/statistics-1.8.2
3 packages installed
```
