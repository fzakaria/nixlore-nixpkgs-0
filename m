From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs-plugin-update: use nix-prefetch-github
Date: Fri, 17 Apr 2026 16:32:11 +0000
Message-ID: <510947.rc3101797332@nixpkgs.nixlore.dev>
In-Reply-To: <510947.rc3101743053@nixpkgs.nixlore.dev>
References: <510947@nixpkgs.nixlore.dev> <510947.rc3101743053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510947#discussion_r3101797332
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/utils/updater.nix b/pkgs/applications/editors/vim/plugins/utils/updater.nix

No. The first commit handles special chars in the `nix-prefetch-url` path. The second commit switched the Github prefetch to the new tooling that handles that internally. 

I kept the history so that it represents the fix for the bug that was found and the recommendation to switch prefetching to a new tool.
