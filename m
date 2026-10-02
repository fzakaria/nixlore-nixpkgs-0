From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: fix yarn-fix.patch
Date: Fri, 02 Oct 2026 19:57:52 +0000
Message-ID: <569551.c5960385917@nixpkgs.nixlore.dev>
In-Reply-To: <569551@nixpkgs.nixlore.dev>
References: <569551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569551#issuecomment-5960385917
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't quite figure out why nixpkgs-review passed this before. It even just did so again, but when I manually ran an outline.src build it failed... I'm kinda curious if we even need to add the `approvedGitRepositories` at all, or if we can just patch the lock file.
