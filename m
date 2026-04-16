From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-plugin-update: prefer release tags by default
Date: Thu, 16 Apr 2026 13:37:24 +0000
Message-ID: <510468.c4260482566@nixpkgs.nixlore.dev>
In-Reply-To: <510468@nixpkgs.nixlore.dev>
References: <510468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510468#issuecomment-4260482566
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `vim-plugin-names` doesn't show in online diff, but that's something that would be nice having help vetting which plugins we want to stay on `HEAD` to prevent massive rollbacks... I tried scripting looking for commit deviation from release tags and bumping ones that stopped cutting releases. But, there are a lot of plugins.. not sure if anything got messed up in merge conflicts / checking
> 
> Just replace all `,HEAD,` with `,,`. Those meant the same thing before this PR. I would actually consider this as a bug, script always adds `HEAD` when adding a plugin

Sorry, think I read your response wrong. I meant that the vim-plugin-names update I wanted checking on was which plugins SHOULD be on HEAD still. 

The question was directed at finding which ones would be TOO BIG of a rollback if we pinned them to a release when they were on HEAD this entire time (not just in the vim-plugin-names file)
