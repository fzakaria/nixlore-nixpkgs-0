From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vue.volar: 3.3.13 -> 3.3.14
Date: Fri, 13 Nov 2026 22:46:12 +0000
Message-ID: <584560.r5899118178@nixpkgs.nixlore.dev>
In-Reply-To: <584560@nixpkgs.nixlore.dev>
References: <584560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584560#pullrequestreview-5899118178
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Checked the following:

- Commit message follows the rules.
- The upstream changes are checked (changelog or compare link).
- License still matches the upstream license.
- The package builds.
  ```shell
  nix build github:r-ryantm/nixpkgs/819ee91950f4e631ca0c7ba61a8f2bcae54f1ee1#vscode-extensions.vue.volar
  ```
- The extension runs (tested inside VSCode).
  ```nix
  (pkgs.vscode-with-extensions.override {
    vscodeExtensions = [
      pkgs.vscode-extensions.vue.volar
    ];
  })
  ```
https://github.com/user-attachments/assets/045c3171-aa47-4c95-803a-7682b2647970

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
