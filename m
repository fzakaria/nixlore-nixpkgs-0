From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers/scripts/remove-old-aliases.py: convert aliases to warnings before throwing or removing; aliases: cleanup
Date: Mon, 27 Oct 2025 02:59:44 +0000
Message-ID: <427017.r3381661718@nixpkgs.nixlore.dev>
In-Reply-To: <427017@nixpkgs.nixlore.dev>
References: <427017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427017#pullrequestreview-3381661718
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I put up my work on doing the clean‐up in https://github.com/NixOS/nixpkgs/pull/456065, and I’ve pushed my script changes to the branch – hope you don’t mind! I had a few more fixes and edge cases handled locally already, and the change to use a dictionary should at least be a performance win if nothing else (not that it matters much). Let me know what you think, but I think this should be good to merge now.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
