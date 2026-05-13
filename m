From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.buildNeovimPlugin: fix lua c modules
Date: Wed, 13 May 2026 14:21:17 +0000
Message-ID: <519733.c4441971415@nixpkgs.nixlore.dev>
In-Reply-To: <519733@nixpkgs.nixlore.dev>
References: <519733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519733#issuecomment-4441971415
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only small concern I would have is anyone externally manually referencing old install locations and might technically be a surprising breaking change if they had workarounds implemented that no longer work and break. Not sure if it's enough of a concern to prevent merging before release cutoff. (Will let others weigh in on that)

Perhaps we could avoid that by symlinking the files in `lib` to `lua/` and then applying this change after the release.
