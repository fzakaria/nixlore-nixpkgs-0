From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octavePackages: Run autoreconf hook on compiled sources
Date: Sun, 08 Mar 2026 18:18:02 +0000
Message-ID: <496611.c4019715720@nixpkgs.nixlore.dev>
In-Reply-To: <496611@nixpkgs.nixlore.dev>
References: <496611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496611#issuecomment-4019715720
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And in the nixpkgs-review nix-shell:

```
(ins)[nix-shell:~/.cache/nixpkgs-review/pr-496611]$ nix shell --impure --expr 'with import ./nixpkgs {}; octave.withPackages (p: with p;[ audio ])' --command octave --eval "pkg list"
Package Name  | Version | Installation directory
--------------+---------+-----------------------
       audio  |  2.0.10 | .../share/octave/octave_packages/audio-2.0.10
1 packages installed
```
