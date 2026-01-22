From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codediff-nvim: fix missing libgomp dependency
Date: Thu, 22 Jan 2026 19:40:59 +0000
Message-ID: <482779.r3694244571@nixpkgs.nixlore.dev>
In-Reply-To: <482779@nixpkgs.nixlore.dev>
References: <482779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482779#pullrequestreview-3694244571
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to make sense https://github.com/esmuellert/codediff.nvim/blob/2f90f645f514955f1e7014b212598fff634bf467/lua/codediff/core/installer.lua#L297 thanks for looking into it. 

I'm not getting error anymore and plugin still seems to work fine.

Reviewed-by: khaneliman <khaneliman@users.noreply.github.com>
