From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nchat: 5.9.15 -> 5.10.15
Date: Tue, 23 Sep 2025 12:43:56 +0000
Message-ID: <445525.r3257826754@nixpkgs.nixlore.dev>
In-Reply-To: <445525@nixpkgs.nixlore.dev>
References: <445525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445525#pullrequestreview-3257826754
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1. Title conventions are the same for commits and PRs. You got the PR name right — make the commit match it. 
2. Updating version isn't enough, you need to regenerate hashes as well. Set `src`'s `hash` to empty string, run `nix-build -A nchat.src`, fill in the second hash from the error message. Then set vendorHash to empty string and do the same.

After you do all this, `git commit --amend` it — every update should take only one commit
