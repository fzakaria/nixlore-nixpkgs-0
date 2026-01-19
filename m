From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nidhogg-nvim: move to non-generated
Date: Mon, 19 Jan 2026 10:07:21 +0000
Message-ID: <481439.c3767492724@nixpkgs.nixlore.dev>
In-Reply-To: <481439@nixpkgs.nixlore.dev>
References: <481439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481439#issuecomment-3767492724
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIK, we have still not reached a consensus on whether it was desirable to move to your solution. Hence, we should not conduct migrations before agreeing on merging

We already did such migrations and raise an error if the user tries to add a non-GitHub plugin (although not a user-friendly one)
https://github.com/NixOS/nixpkgs/pull/376366
https://github.com/NixOS/nixpkgs/commit/c87fe13cb4bd74511a6155c5e9f99ad9df7cb1e6
https://github.com/NixOS/nixpkgs/pull/376366#discussion_r1932831941

I do, however, agree that my PR is stale, no idea why, and how I can improve that situation

Also, that `fetchFromGitea` was added in https://github.com/NixOS/nixpkgs/pull/480024/changes#diff-54bef7a6c9c5497e77086f7935fbfe5c45e285f36f12f15b7044f42430e8e3ebR7 without changing the update script, so it is clear the author of that PR didn't use the script
