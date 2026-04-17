From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-plugin-update: prefer release tags by default
Date: Fri, 17 Apr 2026 05:03:57 +0000
Message-ID: <510468.rc3097982789@nixpkgs.nixlore.dev>
In-Reply-To: <510468.rc3095950788@nixpkgs.nixlore.dev>
References: <510468@nixpkgs.nixlore.dev> <510468.rc3095950788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510468#discussion_r3097982789
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names

Perhaps it's best do the migration in smaller "waves".
For example, start with a small limit of 30 days. Then do the same check a month later. Repeat every couple of months (perhaps we'll have a bot for this - and vice versa - one day).
