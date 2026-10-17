From: "DerGrumpf" <DerGrumpf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcp-proxy-for-aws: init at v1.8.0
Date: Sat, 17 Oct 2026 18:59:29 +0000
Message-ID: <542430.c6239081841@nixpkgs.nixlore.dev>
In-Reply-To: <542430@nixpkgs.nixlore.dev>
References: <542430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542430#issuecomment-6239081841
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I might remind you to read the CONTRIBUTION.md again :)
please squash your commits and reorder them, so your maintainer commit is first as CONTRIBUTION.md says.

## Commit conventions

  • Create one commit for each logical unit.
  • If you have commits  pkg-name: oh, forgot to insert whitespace : squash
  commits in this case.
  Use  git rebase -i .
  See Squashing Commits https://git-scm.com/book/en/v2/Git-Tools-Rewriting-
  History#_squashing for additional information.
  • For consistency, there should not be a period at the end of the commit
  message's summary line (the first line of the commit message).
  • When adding yourself to  maintainer-list.nix , make a separate commit with
  the message  maintainers: add <handle> .
  Add the commit before those making changes to the package or module.
  See Nixpkgs Maintainers /storage/programming/nixpkgs/maintainers/README.md
  for details.
  • Make sure you read about any commit conventions specific to the area
  you're touching.
  See:
    • Commit conventions /storage/programming/nixpkgs/doc/README.md#commit-
    conventions for changes to  doc , the Nixpkgs manual.
    • Commit conventions /storage/programming/nixpkgs/lib/README.md#commit-
    conventions for changes to  lib .
    • Commit conventions /storage/programming/nixpkgs/nixos/README.md#commit-
    conventions for changes to  nixos .
    • Commit conventions /storage/programming/nixpkgs/pkgs/README.md#commit-
    conventions for changes to  pkgs .
