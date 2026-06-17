From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.lists: remove fold
Date: Wed, 17 Jun 2026 19:38:05 +0000
Message-ID: <531845.r4519029115@nixpkgs.nixlore.dev>
In-Reply-To: <531845@nixpkgs.nixlore.dev>
References: <531845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531845#pullrequestreview-4519029115
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Seems [some codebases](https://github.com/search?q=lang%3Anix+%2F%5C.fold+%5B%5E%3D%5D%2F&type=code) still use plain `fold` they never migrated.

Most popular consumer beeing home-manager in older versions.

I think we should instead convert into a throw which provides a better ux than `attribute missing` users would get from a removal.
