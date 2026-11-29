From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml-c4: drop
Date: Sun, 29 Nov 2026 17:14:18 +0000
Message-ID: <594974.r6103921548@nixpkgs.nixlore.dev>
In-Reply-To: <594974@nixpkgs.nixlore.dev>
References: <594974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594974#pullrequestreview-6103921548
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As described in [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#steps-to-remove-a-package-from-nixpkgs), we need to add a throw to notify users and explain why the package has been removed:
```nix
plantuml-c4 = throw "'plantuml-c4' has been removed, as 'plantuml' already ships C4 in its stdlib: use '!include <C4/...>'"; # Added 2026-11-30
```
