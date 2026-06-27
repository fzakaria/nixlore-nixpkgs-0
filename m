From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: sort and refactor package attrs, fix libcosmicAppHook wrapping
Date: Sat, 27 Jun 2026 20:02:52 +0000
Message-ID: <534694.r4586126462@nixpkgs.nixlore.dev>
In-Reply-To: <534694@nixpkgs.nixlore.dev>
References: <534694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534694#pullrequestreview-4586126462
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The commit reordering the attributes also adds new attributes like `env.VERGEN_GIT_SHA`. Please split that commit into one that reorders existing attributes and a second one that adds new ones.
