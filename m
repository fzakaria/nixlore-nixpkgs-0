From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mattermost: add .patch files for user limit and banner removal
Date: Mon, 25 May 2026 03:03:37 +0000
Message-ID: <522925.c4531170056@nixpkgs.nixlore.dev>
In-Reply-To: <522925@nixpkgs.nixlore.dev>
References: <522925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522925#issuecomment-4531170056
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One alternative I'll put forward if the licensing thing doesn't pan out is disabling these by default with a package option and being able to enable them with a module option so it doesn't get cached on Hydra and people have the ability to choose.

That's a good idea. We'd be willing to maintain the patches on every major release since we're actively using and updating Mattermost ourselves.
