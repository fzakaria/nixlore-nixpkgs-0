From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-xet: init at 0.2.0
Date: Wed, 10 Dec 2025 22:21:37 +0000
Message-ID: <469690.c3639198833@nixpkgs.nixlore.dev>
In-Reply-To: <469690@nixpkgs.nixlore.dev>
References: <469690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469690#issuecomment-3639198833
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@con-f-use The repo that's linked in the PR description? Looks alive to me. The version added in this PR was released just ~3 weeks ago.

---

Ok, I looked into it more. Here's some context for the sake of completeness...

This is the original Xet project (that I was unaware of before your comment): https://github.com/xetdata/xet-core

If you look at the line just under the deprecation notice you can see that they joined Huggingface. This PR adds Huggingface's maintained version of Xet, not the deprecated one. Link to the repo: https://github.com/huggingface/xet-core

We even have `hf-xet` (another program from the same repo) already in `nixpkgs`: https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/development/python-modules/hf-xet/default.nix

As mentioned, I also correctly linked the maintained fork in the PR description.
