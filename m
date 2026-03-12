From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvAdapters: add `overrideMkDerivationArgs`
Date: Thu, 12 Mar 2026 12:21:12 +0000
Message-ID: <496862.rc2924253996@nixpkgs.nixlore.dev>
In-Reply-To: <496862.rc2893172063@nixpkgs.nixlore.dev>
References: <496862@nixpkgs.nixlore.dev> <496862.rc2893172063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496862#discussion_r2924253996
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix

Hi @SomeoneSerge, I appreciate your feedback! I took the following actions and want to share the following thoughts:

- *Use-case in commit message*: I've detailed my use-case in the commit message, as suggested. I think that makes a lot of sense to provide it as context, in case, as you've said, someone in the future is considering removing the function again.
- *Tracibility of changes.* I do appreciate your thoughtfulness on the tracability of changes, and I want to disclose that I have not considered that when making these changes. I do feel though as if this change is "in line" with practices in this repository, and personally think we should not worry about this aspect too much! Please do let me know if you feel strongly about this, and I would be happy to incorporate any changes you were to suggest!
- *Referencing previous work.* Thank you for mentioning those technical aspects to me! I do not have much pracitical experience with `git cherry-pick -x` indeed. I've read through the man page and I am not quite clear if I should or should not reference your commit hash. I've settled on leaving this as is (referencing only the PR), as I don't think there will be much practical benefit in changing anything. Please do let me know if you feel differently about this, and I am happy to incorporate any suggestions!
- *Authorship and attribution*: I've added you as co-author as suggested. My apologies for not having done that originally! Please do speak out if you feel that you should be the author of this commit, and I will happily change the metadata accordingly! I would not mind being "co-author" on this one. Frankly, I have not considered authorship and just went with what Git produced the way I used it! I hope I did not, unintentionally, seem disrespectful here!
