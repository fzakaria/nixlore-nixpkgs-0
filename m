From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hayabusa-sec: fix eval of update script
Date: Mon, 10 Aug 2026 08:23:42 +0000
Message-ID: <551041.c5237711672@nixpkgs.nixlore.dev>
In-Reply-To: <551041@nixpkgs.nixlore.dev>
References: <551041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551041#issuecomment-5237711672
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

? `gitUpdater` is also for tags, I think you are mixing it up with `unstableGitUpdater`?

Edit: switched it back to using `nix-update-script` (as that seems preferred here).
