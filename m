From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.devpi-*: updates & broken test
Date: Wed, 09 Dec 2026 19:06:22 +0000
Message-ID: <584100.r6267336569@nixpkgs.nixlore.dev>
In-Reply-To: <584100@nixpkgs.nixlore.dev>
References: <584100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584100#pullrequestreview-6267336569
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209190622.oXs5z971Y5MXjhTZX1DOkYdqzroIH7zHGXv9ZrqwVic@z>

Changes requested.

Let's get this ready for a merge:
1. Take the list of PRs you mentioned and put it in a `Supersedes` list: `Supersedes #12345 #23456` etc.
2. For each of those reference PRs, open them and add a comment `Superseded by #584100` and close that PR.
3. Rebase on `master`
4. Run your updates one more time to make sure you're current.

For future reference, please don't delete comments. Hide them instead (same menu).
