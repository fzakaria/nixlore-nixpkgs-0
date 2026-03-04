From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picoclaw: init at 0.2.0
Date: Wed, 04 Mar 2026 06:44:52 +0000
Message-ID: <492249.r3887449742@nixpkgs.nixlore.dev>
In-Reply-To: <492249@nixpkgs.nixlore.dev>
References: <492249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492249#pullrequestreview-3887449742
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the NixOS module, I don't think this is the right way to do it. That said, I can be wrong. I'll wait for someone else to pickup this PR and review it.

If I can suggest you something in the meantime, is to create another PR where only your 2 first commits are so we can quickly merge the PR related to the introduction of Picoclaw in Nix, then focus only on the PR for adding the NixOS module later on (an alternative would be to remove the commit related to the NixOS module from this PR and open a new one with that commit only).

What do you think ?
