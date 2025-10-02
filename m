From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 1c enterprise client: init at (8.3.27.1606)
Date: Thu, 02 Oct 2025 05:06:24 +0000
Message-ID: <447739.c3359100797@nixpkgs.nixlore.dev>
In-Reply-To: <447739@nixpkgs.nixlore.dev>
References: <447739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447739#issuecomment-3359100797
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OP, note that we have local title conventions (apply for both commits and PRs). The correct format should be `PROGRAM: CHANGES`, if you're editing a package, or `nixos/PROGRAM: CHANGES`, if it's a NixOS module. For package init commits, the title format is `PROGRAM: init at VERSION`.

See more in the contributing docs.

May `git commit --amend`, `git rebase -i` and `git push --force-with-lease` be with you 🖖
