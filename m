From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harper: 1.4.1 -> 1.5.1
Date: Thu, 22 Jan 2026 23:47:59 +0000
Message-ID: <482827.c3787392364@nixpkgs.nixlore.dev>
In-Reply-To: <482827@nixpkgs.nixlore.dev>
References: <482827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482827#issuecomment-3787392364
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really related to this PR I think, but the VS Code extension is not building for me:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482827`
Commit: `62e781572451ae007706025f5ab597eeb9deab48`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- vscode-extensions.elijah-potter.harper

  :white_check_mark: 1 package built:

- harper

The error is:
```
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
error: hash mismatch in fixed-output derivation '/nix/store/5bq8sggjgigisyck48v5366dv1lgq8fx-elijah-potter-harper.vsix.drv':
         specified: sha256-VAQUB2Wi4asJKJddCdIB9rTPbknXDwyJNnYwKOFJUL8=
            got:    sha256-3VY3cYijS6pcFW8n9nRz0nnFOSmrPV0o5+phf2CB1+s=
error: Cannot build '/nix/store/mf2ny6ihdh8yd0g93yaxq9bahhrc18ms-vscode-extension-elijah-potter-harper-1.5.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/q6xgvh0rwr77d0mqibc1a192244hb3b5-vscode-extension-elijah-potter-harper-1.5.1
```
