From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vicinae: Added vicinae
Date: Wed, 08 Oct 2025 15:06:08 +0000
Message-ID: <449957.c3382012017@nixpkgs.nixlore.dev>
In-Reply-To: <449957@nixpkgs.nixlore.dev>
References: <449957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449957#issuecomment-3382012017
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OP, note that we have local title conventions (apply for both commits and PRs). The correct format should be `PROGRAM: CHANGES`, if you're editing a package, or `nixos/PROGRAM: CHANGES`, if it's a NixOS module.

Also, new packages are supposed to be added in two commits:
1. new maintainer entry (optional, only if it's your first package/module/test),
2. new package itself.

See more in the contributing docs on commit naming and commit hygiene.

May `git commit --amend`, `git rebase -i` and `git push --force-with-lease` be with you 🖖 DO NOT CLOSE THE PR
