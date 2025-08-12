From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: compare eval consistency and performance between Lix / Nix versions
Date: Tue, 12 Aug 2025 08:16:41 +0000
Message-ID: <427724.c3178229786@nixpkgs.nixlore.dev>
In-Reply-To: <427724@nixpkgs.nixlore.dev>
References: <427724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427724#issuecomment-3178229786
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just rebased and used the latest commit hashes for the newly used actions after the recent Dependabot updates.

Also added commit to fix the `actions/download-artifact` hashes, where Dependabot likely tripped over a non-commit-hash reference and updated to the latest main commit instead of the `v5.0.0` tag. The difference was only some READMEs, so I changed all of them to the v5.0.0 tag explicitly now.
