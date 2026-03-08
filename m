From: "eprovst" <eprovst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiviewer-for-f1: 2.3.0 -> 2.6.0
Date: Sun, 08 Mar 2026 02:31:14 +0000
Message-ID: <497746.c4018016659@nixpkgs.nixlore.dev>
In-Reply-To: <497746@nixpkgs.nixlore.dev>
References: <497746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497746#issuecomment-4018016659
X-GitHub-Login: eprovst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There appears to be some misunderstanding here, I can attest the current maintainer is in fact very responsive. The difficulty has been that the update script was broken, which unfortunately went undiscovered until this race weekend. The alternative, manual updates, require intervention from a committer (not just the maintainer) to be merged, which, given the scale of nixpkgs, simply takes time.

As previously mentioned, this pull request is a duplicate of #497318. Within minutes it was reviewed by the maintainer, but it is, at the time of writing, still waiting for a committer to come along (as does an earlier pull request to update to 2.5.1).

The update script has been corrected yesterday (see #497406) and once the r-ryantm bot runs it, (by my estimations next Friday) upstream updates will result in automated pull requests that can be merged directly by the maintainer without needing committer intervention. So, worst case, 2.6.0 should be broadly available by the next qualifying round.
