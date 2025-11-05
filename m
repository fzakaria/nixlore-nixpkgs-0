From: "bentalexanderhaase" <bentalexanderhaase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace: installation not wokring anymore due to removed 'webkitgtk_4_0' dependency
Date: Wed, 05 Nov 2025 06:13:01 +0000
Message-ID: <454151.c3489531105@nixpkgs.nixlore.dev>
In-Reply-To: <454151@nixpkgs.nixlore.dev>
References: <454151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454151#issuecomment-3489531105
X-GitHub-Login: bentalexanderhaase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@BentHaase](https://github.com/BentHaase) from Citrix:
> 
> > The selfservice component of the Citrix Workspace app for Linux strictly depends on webkit2gtk-4.0
> 
> This basically means: we invested heavily on these components a couple of years ago and doing a refactor requires us to clear the schedule of the responsible team. Also known as: deal_with_it.jpg
> 
> Injecting `webkitgtk_4_0` from 25.05 is basically what Citrix is doing. I would be surprised if they take the time to fix vulnerabilities in outdated libraries. Until Citrix makes moves my guess is that there's little to be done.

Thank you for the clarification. I’ll reach out to Citrix and open a ticket on this issue to raise their awareness — even though their engineers are probably already aware of the dependency situation. At least it might help underline that this problem affects a number of users relying on Citrix Workspace daily.
