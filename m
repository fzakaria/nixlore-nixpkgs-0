From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-plugin-update: prefer release tags by default
Date: Thu, 16 Apr 2026 20:36:14 +0000
Message-ID: <510468.rc3096219477@nixpkgs.nixlore.dev>
In-Reply-To: <510468.rc3095950788@nixpkgs.nixlore.dev>
References: <510468@nixpkgs.nixlore.dev> <510468.rc3095950788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510468#discussion_r3096219477
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names

Was kinda hoping for opinions from everyone on the heuristic. Right now I pretty much have been bouncing between 30 - 60 days cutoff. If the current plugin is tracking a commit that is under X days out of sync with release, we let it rollback to last tag kind of a thing.
