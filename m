From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixtamal:_1.1.4_=E2=86=92_1.1.5;_multi-output_d?= =?utf-8?q?erivation?=
Date: Sat, 21 Mar 2026 15:40:27 +0000
Message-ID: <501660.c4103586406@nixpkgs.nixlore.dev>
In-Reply-To: <501660@nixpkgs.nixlore.dev>
References: <501660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501660#issuecomment-4103586406
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix profile add github:toastal/nixpkgs/nixtamal-1.1.5#nixtamal
$ nix profile list
Name:               nixtamal
Flake attribute:    legacyPackages.x86_64-linux.nixtamal
Original flake URL: github:toastal/nixpkgs/nixtamal-1.1.5
Locked flake URL:   github:toastal/nixpkgs/b48f5ac8b7528e00a9e8df16bbd089d31b25bc1e?narHash=sha256-9QxzdvmDDaU4tmxlpwiC7oQBz/xsAtGcaOmtAEdZCYE%3D
Store paths:        /nix/store/024km9ki9d8f4blgbbi87vpdif4qlvkk-ocaml5.4.1-nixtamal-1.1.5-man /nix/store/1rc5y2l54jv4g3lpv1nkp2zvgdiqwzbd-ocaml5.4.1-nixtamal-1.1.5-data /nix/store/lamckn58r68mmi79hd7bb9b32nhrlkfr-ocaml5.4.1-nixtamal-1.1.5-bin /nix/store/x8gx7imsccdfkygwqz6x6m1acn1q1xfv-ocaml5.4.1-nixtamal-1.1.5-doc
$ nixtamal --version
1.1.5
$ man nixtamal
… opens $PAGER
$ nix profile remove nixtamal
removing 'github:toastal/nixpkgs/nixtamal-1.1.5#legacyPackages.x86_64-linux.nixtamal'
$ man nixtamal
No manual entry for nixtamal
$ nixtamal --version
1.1.6
(I am still trying to figure out why more overlay doesn’t work for me, but the profile does)
```
