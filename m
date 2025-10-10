From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stoat-desktop: init at 1.1.12; maintainers: add v3rm1n0
Date: Fri, 10 Oct 2025 15:38:34 +0000
Message-ID: <450455.r3324356133@nixpkgs.nixlore.dev>
In-Reply-To: <450455@nixpkgs.nixlore.dev>
References: <450455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450455#pullrequestreview-3324356133
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@v3rm1n0, thank you very much for your contribution!

Here are some suggestions:
1. stoat-desktop got a new release: `v1.1.11`. Please rebase your commit to init at that version.
2. It's better to add yourself as a maintainer in a separat commit.
- Commit 1: `maintainers: add v3m1n0`
- Commit 2: `stoat-desktop: init at 1.1.11`
3. If this package replaces `revolt-desktop`, I would update `pkgs/top-level/aliases.nix` and `doc/release-notes/rl-2511.section.md`
- You can do something like this in aliases.nix: `revolt-desktop = throw "'revolt-desktop' has been replaced by 'stoat-desktop'; # Added 2025-10-10"`
- The docs should contain a similar message under `Backwards Incompatibilites` (I think) and a link to the rename announcement.

If you don't want to do this, I can create a follow-up pull request.
But you should at least follow suggestion 2.

Have a great day!
