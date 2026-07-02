From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: 2.8.4 -> 2.8.5
Date: Thu, 02 Jul 2026 18:25:54 +0000
Message-ID: <537685.c4869283698@nixpkgs.nixlore.dev>
In-Reply-To: <537685@nixpkgs.nixlore.dev>
References: <537685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537685#issuecomment-4869283698
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: the patch excludes 2 files ( doc files ) as they don't apply correctly.
Command used was:
```
nix build --expr 'let pkgs = (import <nixpkgs> {}).pkgs; in pkgs.fetchpatch2 {
                                               name = "CVE-2026-54161.patch";
                                               url = "https://patch-diff.githubusercontent.com/raw/networkupstools/nut/pull/3499.patch";
                                               hash = "sha256-wTWQPu7K7EdkjVQo4bgc/338jSGAzx1yEcEiylayoZw=";
                                               excludes = [
                                                 "NEWS.adoc"
                                                 "docs/nut.dict"
                                               ];
                                             }
                                         ' --impure
```
