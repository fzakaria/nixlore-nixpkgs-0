From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_cosh:_0.4.0_=E2=86=92_0.4.1;_vimPlugins.cosh:_i?= =?utf-8?q?nit_at_0.4.1?=
Date: Fri, 16 Oct 2026 12:13:49 +0000
Message-ID: <574272.rc4294527318@nixpkgs.nixlore.dev>
In-Reply-To: <574272.patch.d1e146797612@nixpkgs.nixlore.dev>
References: <574272@nixpkgs.nixlore.dev> <574272.patch.d1e146797612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574272#discussion_r4294527318
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cosh/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cosh/default.nix

Syntax highlighting now works, but if I open a new empty file, it errors out
```
Error in BufNewFile Autocommands for "*.ch"..FileType Autocommands for "*"..Syntax Autocommands for "*"..function <SNR>17_SynSet[26]..script /nix/store/fv9z25vfa07ppyrwba4xrh12gs44sw8i-vimplugin-cosh-0.4.1/syntax/cosh.vim:
line  215:
E749: Empty buffer
```
If I paste some content into it, highlighting works fine. I guess this is an upstream issue?
