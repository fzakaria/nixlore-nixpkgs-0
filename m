From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] linuxPackages: add kernelModuleInstallHook, apply hook to appropriate packages
Date: Mon, 30 Nov 2026 16:18:08 +0000
Message-ID: <578004.c7284443922@nixpkgs.nixlore.dev>
In-Reply-To: <578004@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004#issuecomment-7284443922
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could you make this PR about only adding the kernelModuleinstallHook and with a few migrations? So it's easier to review it here and migrate in a separate PR.
> 
> Sure, I will pick a few packages where the hook provides value and leave the rest for a followup.

Yeah my suggestions is to create two PRs, one with the hook init and three or four migrations. 

And another one or two with the rest of the migrations (base is PR#1's branch)
