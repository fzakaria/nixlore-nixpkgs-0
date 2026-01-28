From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How do I get vsrocq to find libraries?
Date: Wed, 28 Jan 2026 21:28:13 +0000
Message-ID: <484870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484870
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to get a basic Rocq setup with the VSCode extension and the standard library, but I can't get them to work together. I've installed `coq.withPackages (ps: [ps.stdlib])` (why isn't this called `rocq.withPackages`?), `rocqPackages.vsrocq-language-server` and `vscode-extensions.rocq-prover.vsrocq`. Loading a file containing

```coq
From Stdlib.Strings Require Import Byte.
```

in VSCode gives an error ("Cannot find a physical path bound to logical path Byte with prefix Stdlib.Strings."), while compiling that file at the command line using `rocq compile` works fine. I couldn't find anything about this in the [documentation](https://nixos.org/manual/nixpkgs/unstable/#sec-language-coq) (even after the changes in https://github.com/NixOS/nixpkgs/pull/480647).

ping maintainers @proux01 @Zimmi48 @CohenCyril

---
GitHub: https://github.com/NixOS/nixpkgs/issues/484870
