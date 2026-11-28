From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netexec: refactored code
Date: Sat, 28 Nov 2026 14:31:09 +0000
Message-ID: <509598.r6098337220@nixpkgs.nixlore.dev>
In-Reply-To: <509598@nixpkgs.nixlore.dev>
References: <509598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509598#pullrequestreview-6098337220
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Builds
- Diffs look good to me
- I tried to run it, but only very basic things

As a summary and extension to what i have written below, maybe this could be cut in commits (since you worked on it maybe you have a better idea/overview what logical units are present):
- maintainer changes
- One for the dependencies, here we have refactoring when we move stuff from postPatch, but also changes that are not refactoring like unpinning, removing and adding dependencies, so this could not just one commit
- One for enabling the tests.
