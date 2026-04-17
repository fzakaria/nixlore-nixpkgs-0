From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-plugin-update: prefer release tags by default
Date: Fri, 17 Apr 2026 13:01:58 +0000
Message-ID: <510468.rc3100464222@nixpkgs.nixlore.dev>
In-Reply-To: <510468.rc3095950788@nixpkgs.nixlore.dev>
References: <510468@nixpkgs.nixlore.dev> <510468.rc3095950788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510468#discussion_r3100464222
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names

Not sure what the graph is trying to convey. I know we have plugins that have various levels of lag time, you can't really plot that on a single line. 

>Perhaps it's best do the migration in smaller "waves".
For example, start with a small limit of 30 days. Then do the same check a month later. Repeat every couple of months (perhaps we'll have a bot for this - and vice versa - one day).

Yeah, I forgot it was also super close to release time so we need to get it in before that if we're going to roll any back so that we don't have stable ahead of unstable.
