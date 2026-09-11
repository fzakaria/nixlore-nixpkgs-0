From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zed-editor: agents sandboxing
Date: Fri, 11 Sep 2026 15:24:28 +0000
Message-ID: <562324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562324
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ze/zed-editor/package.nix

Zed now proposes agents sandboxing, which requires additional dependencies (namely, bwrap):
https://zed.dev/docs/ai/sandboxing#platform-support

> Zed needs a runnable, non-setuid `bwrap` binary on your `$PATH`.

These could be enabled using a top level input boolean

_As well, the home manager module might have a boolean option to enable it (which I'm guessing could just replace the `programs.zed-editor.package` 's default)_
_https://github.com/nix-community/home-manager/blob/master/modules/programs/zed-editor.nix_

## Related

- https://github.com/zed-industries/zed/tree/main/nix/tests/sandboxing

## Mentions CC

- nixpkgs
	- @GaetanLepage 
	- @niklaskorz 
	- @mjm 
	- @schembriaiden
- home manager module
	- @alinnow
	- @zh4ngx

---
GitHub: https://github.com/NixOS/nixpkgs/issues/562324
