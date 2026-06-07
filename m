From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: enable __structuredAttrs
Date: Sun, 07 Jun 2026 21:08:03 +0000
Message-ID: <528753.c4644104720@nixpkgs.nixlore.dev>
In-Reply-To: <528753@nixpkgs.nixlore.dev>
References: <528753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528753#issuecomment-4644104720
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @panchoh Could you run Emacs [tests](https://github.com/NixOS/nixpkgs/blob/8d71f6e12d56c43a8da19b0656cd27b66e8d8831/pkgs/applications/editors/emacs/make-emacs.nix#L483-L487), especially the `withPackages` test?

(Thanks for the pointer!)

```bash
nix build .#emacs.passthru.tests.{emacs-daemon,withPackages}
```
Test passed ok (returned `0` to the shell), in roughly 13 min.
