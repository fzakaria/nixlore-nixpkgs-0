From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: 7.5.5 -> 7.11.7
Date: Sun, 22 Nov 2026 13:29:29 +0000
Message-ID: <591716.r6012391718@nixpkgs.nixlore.dev>
In-Reply-To: <591716@nixpkgs.nixlore.dev>
References: <591716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591716#pullrequestreview-6012391718
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please use the PR template including the checklist.

---

I'm not sure it makes a lot of sense here to split this into two commits. As you already mentioned, you cannot have the version update without handling the health endpoint, but at the same time the health endpoint doesn't even exist yet in the old version (which I guess is why you had to move the changes in the nixos test to the second commit). Since this PR isn't particularly large, I wouldn't mind if you just combined everything into one commit. But not a blocker for me.
